From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Wed, 03 Nov 2021 08:13:49 +0000
Message-ID: <143847.c958730794@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-958730794
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could. `systemd` updates need to go to staging and the staging-next cycle, so take some time.

Could you file a PR that `fetchpatch`'es 218c0839b24853899d2ea15cb2973ab0d56a7f31 and /9e47ea7c98d1f4e0a75edb5d1590e5742f253317 from systemd-stable until 249.6 is tagged?
