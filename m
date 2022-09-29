From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 15:26:10 +0000
Message-ID: <192285.rc983694191@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982808561@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982808561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983694191
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, fetchFromGitea, fetchYarnDeps
> +, fixup_yarn_lock, yarn, nodejs
> +, python3, pkg-config, libsass
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "admin-fe";
> +  version = "2022-09-10";

Changed as suggested. See also <https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983528802>.
