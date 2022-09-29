From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 13:15:05 +0000
Message-ID: <192285.rc983528802@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982805787@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982805787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983528802
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, fetchFromGitea, fetchYarnDeps
> +, fixup_yarn_lock, yarn, nodejs
> +, jpegoptim, oxipng, nodePackages
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pleroma-fe";
> +  version = "2022-09-10";

Although it is based on the stable branch which might create some confusion, it appears as that <https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming> is quite strict on version names.
