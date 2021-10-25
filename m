From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nali: init at 0.3.1
Date: Mon, 25 Oct 2021 14:28:32 +0000
Message-ID: <142832.rc735658827@nixpkgs.nixlore.dev>
In-Reply-To: <142832.rc735509509@nixpkgs.nixlore.dev>
References: <142832@nixpkgs.nixlore.dev> <142832.rc735509509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142832#discussion_r735658827
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nali-go/default.nix b/pkgs/tools/networking/nali-go/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "nali-go";

I'll explain that the package name is referenced from the [AUR](https://aur.archlinux.org/packages/nali-go/), and that this project was rewritten from [a JavaScript project of the same name](https://github.com/SukkaW/nali-cli), but given that the original JavaScript project is not available on nixos, I'll apply the change.
