From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 03 May 2021 23:31:56 +0000
Message-ID: <102547.c831598826@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-831598826
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audio output in mumble has been problematic since today for me. Could be related to the 0.3.26 update, but someone on the Pipewire tracker says they see it with 0.3.25 as well.

Basically audio output over ALSA suddenly stops working, if I reapply audio output settings in mumble, without changing anything, it starts working again. Until output suddenly vanishes again. Very annoying.

Update 2021/05/06: Talked to the mumble folks on freenode and lo and behold, two days later a dev says the Pipewire support was almost ready, and they migrated to Pipewire themselves yesterday to test it.
