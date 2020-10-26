From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Mon, 26 Oct 2020 18:08:37 +0000
Message-ID: <98936.c716730200@nixpkgs.nixlore.dev>
In-Reply-To: <98936@nixpkgs.nixlore.dev>
References: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-716730200
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another issue that seem to be related. Running tdm via the ``tdm`` command start and I can start a game, but there is not audio. Running ``cd ~/.local/share/tdm && steam-run ./thedarkmod.x64`` work however. The relevent line are:
```
----- Initializing OpenAL -----
Setup OpenAL device and context
OpenAL: no device found, sound disabled
```
When it doesn't work and
```
----- Initializing OpenAL -----
Setup OpenAL device and context
OpenAL: found device 'ALSA Default'
OpenAL: found device 'HD-Audio Generic, HDMI 0 (CARD=Generic,DEV=3)'
OpenAL: found device 'HD-Audio Generic, HDMI 1 (CARD=Generic,DEV=7)'
OpenAL: found device 'HD-Audio Generic, HDMI 2 (CARD=Generic,DEV=8)'
OpenAL: found device 'HD-Audio Generic, HDMI 3 (CARD=Generic,DEV=9)'
OpenAL: found device 'HD-Audio Generic, ALC236 Analog (CARD=Generic_1,DEV=0)'
OpenAL: using 'OpenAL Soft'
OpenAL: HRTF is available
OpenAL vendor: OpenAL Community
OpenAL renderer: OpenAL Soft
OpenAL version: 1.1 ALSOFT 1.19.1
OpenAL: found EFX extension
OpenAL: HRTF is disabled (reason: 0 = ALC_HRTF_DISABLED_SOFT)
OpenAL: found 256 hardware voices
```
with the second option
