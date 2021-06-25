From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 10:13:25 +0000
Message-ID: <128037.rc658655041@nixpkgs.nixlore.dev>
In-Reply-To: <128037.rc658640735@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.rc658640735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658655041
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix b/pkgs/applications/graphics/inkscape/extensions/applytransforms/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "inkscape-applytransforms";
> +  version = "0.0.0+unstable=2021-05-11";

why? your suggestion is not the format recommended in the manual (https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming), and AFAICS also not the format that the discussion at https://discourse.nixos.org/t/brainstorming-for-rfc-pname-and-version/12873/83 is converging towards. I don't see how it is superior to the version from the PR.
