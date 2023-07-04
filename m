From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsclient: init at 1.5, pam_dp9ik: init at 1.5
Date: Tue, 04 Jul 2023 20:26:49 +0000
Message-ID: <240960.rc1252340391@nixpkgs.nixlore.dev>
In-Reply-To: <240960.patch.17b5dc870598@nixpkgs.nixlore.dev>
References: <240960@nixpkgs.nixlore.dev> <240960.patch.17b5dc870598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240960#discussion_r1252340391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tlsclient/default.nix b/pkgs/tools/admin/tlsclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pkg-config
> +, openssl
> +, installShellFiles
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tlsclient";
> +  version = "unstable-2022-12-20";

Why are we not using the stable version https://git.sr.ht/~moody/tlsclient/tree/v1.3 ?
