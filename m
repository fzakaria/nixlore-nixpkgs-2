From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Mon, 22 Apr 2024 14:00:43 +0000
Message-ID: <166499.c2069554009@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-2069554009
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `--fast` with `--build-host ...` works for me.

This solution was mentioned in the [above Discourse](https://discourse.nixos.org/t/deploy-nixos-configurations-on-other-machines/22940/23), and explained here:
https://www.haskellforall.com/2023/01/announcing-nixos-rebuild-new-deployment.html

Thanks @ghostbuster91 and @Gabriella439 for the tip. :)
