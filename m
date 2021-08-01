From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirula: init at unstable-2021-07-11
Date: Sun, 01 Aug 2021 11:55:02 +0000
Message-ID: <132241.rc680500074@nixpkgs.nixlore.dev>
In-Reply-To: <132241.patch.13c35ee7e770@nixpkgs.nixlore.dev>
References: <132241@nixpkgs.nixlore.dev> <132241.patch.13c35ee7e770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132241#discussion_r680500074
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sirula/default.nix b/pkgs/tools/wayland/sirula/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pkg-config
> +, gtk3
> +, gtk-layer-shell
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sirula";
> +  version = "574725bc307fc704c42380cd0fa50b0b80c4764d";

Version should be the date with a `unstable-` added before it (https://nixos.org/manual/nixpkgs/stable/#sec-package-naming)
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
