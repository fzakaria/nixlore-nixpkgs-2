From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:54:15 +0000
Message-ID: <161788.c1097498481@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097498481
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Is there a reason you did not do it this way?

I know when I first started making the modules, I did it since calamares expects to have something to chroot into when applying actions from some modules, however since now pretty much everything is in `nixos-customize-config`, maybe it's not needed anymore. Lemme do a quick test, I'll let you know in a few minutes
