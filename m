From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Tue, 05 Apr 2022 20:55:54 +0000
Message-ID: <167181.c1089336615@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1089336615
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has stopped working for me again. Seems to be somewhat nondeterministic.

When I posted that it might be working again, I followed the steps in my bug report but failed to reproduce the bug. I then edited the config and built a basic system that seemed to work fine.

Because I forgot to configure SSH access, I re-`dd`-d the SD card and tried to reinstall and it stopped working again. It also doesn't work any more with the config from the previous, working install without SSH access.

Maybe we should post a comment on #22014?
