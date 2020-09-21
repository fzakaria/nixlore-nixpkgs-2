From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package terraform-provider-libvirt-0.6.2 is not supported on x86_64-darwin
Date: Mon, 21 Sep 2020 17:00:48 +0000
Message-ID: <98398.c696243505@nixpkgs.nixlore.dev>
In-Reply-To: <98398@nixpkgs.nixlore.dev>
References: <98398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98398#issuecomment-696243505
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK what everyone else's opinion is on whether `terraform.full` or `terraform` should be default, but we should certainly add an option to make this a bit cleaner.

Thoughts on a separate `terragrunt` and `terragrunt.full`? Or just an option like polybar etc
https://github.com/NixOS/nixpkgs/blob/c8479286c77f66d829894114c4481de75d25d8c8/pkgs/applications/misc/polybar/default.nix#L14

There is the concern of changing the behavior for existing users. IDK how nixpkgs/nixos approaches breaking changes.
