From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmpk: 0.5.1 -> 0.7.2
Date: Wed, 11 Nov 2020 11:23:12 +0000
Message-ID: <102521.r528079299@nixpkgs.nixlore.dev>
In-Reply-To: <102521@nixpkgs.nixlore.dev>
References: <102521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102521#pullrequestreview-528079299
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

vmpk does not need MIDI hardware, it only needs ALSA MIDI sequencer. (If `aplaymidi -l` does not give an error it should work. The old vmpk should work as well.)

vmpk 0.7.2 seems to [require](https://sourceforge.net/p/vmpk/bugs/53/) drumstick with libpulseaudio — otherwise drumstick does not ship libdrumstick-rt-eassynth.so — but even with this plugin installed drumstick seems unable to find it. This requires further investigation…
