From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-export: init at 22.11.0
Date: Sat, 04 Mar 2023 00:35:02 +0000
Message-ID: <219334.rc1125168863@nixpkgs.nixlore.dev>
In-Reply-To: <219334.patch.255613063f1a@nixpkgs.nixlore.dev>
References: <219334@nixpkgs.nixlore.dev> <219334.patch.255613063f1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219334#discussion_r1125168863
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian-export/default.nix b/pkgs/applications/misc/obsidian-export/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zoni";
> +    repo = "obsidian-export";
> +    rev = "v${version}";
> +    hash =
> +      if lib.stdenv.isDarwin
> +      then "sha256-mOr8QjuCkiw4rLQH3y/hlo+pPSZVvGyfb5vEGxW2/4g="
> +      else "sha256-hfYpSYDA5SsMyk1egvSzKS7/OJ176Z3NHbIT06QqSRc=";

why the different hash for darwin, out of interest? it's the same repository being downloaded, surely?
