From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 01:34:15 +0000
Message-ID: <165125.c1075817241@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1075817241
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @virchau13 Any chance this is fixed by #165231? Audio is currently broken on NixOS unstable if you use GNOME and PulseAudio (i.e. if you didn't enable PipeWire explicitly).

I'm not at my computer right now, but I doubt it because:

- I don't use GNOME (or any DE),
- I explicitly enable PipeWire and disable PulseAudio,
- it still didn't work after I disabled Wireplumber and enabled pipewire-media-session.

I'll test it anyway though :P
