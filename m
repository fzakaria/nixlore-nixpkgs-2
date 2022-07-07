From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28.1 crash when get list packages
Date: Thu, 07 Jul 2022 15:27:45 +0000
Message-ID: <180537.c1177792453@nixpkgs.nixlore.dev>
In-Reply-To: <180537@nixpkgs.nixlore.dev>
References: <180537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180537#issuecomment-1177792453
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to go through this issue with @stanislavsay earlier today but I didn't manage to reproduce this issue on both `nixpkgs-unstable` and `nixpkgs-22.05`.

Could this be some kind of a faulty `gnutls` input? I'm pretty sure that's not related to native-comp, though since the PR #176780 that enables it by default for `pkgs.emacs` is not merged yet. It's also worth to mention that @stanislavsay installed NixOS on a QEMU VM. Albeit highly unlikely, but could this be the culprit?
