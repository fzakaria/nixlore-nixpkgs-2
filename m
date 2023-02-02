From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdsn-zsh-config: init at 0.6.0
Date: Thu, 02 Feb 2023 23:45:31 +0000
Message-ID: <213206.rc1095207026@nixpkgs.nixlore.dev>
In-Reply-To: <213206.patch.8236410735c8@nixpkgs.nixlore.dev>
References: <213206@nixpkgs.nixlore.dev> <213206.patch.8236410735c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213206#discussion_r1095207026
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/agdsn-zsh-config/default.nix b/pkgs/shells/zsh/agdsn-zsh-config/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, coreutils
> +, inetutils
> +, procps
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {

`stdenvNoCC.mkDerivation` is more appropriate for packages not needing a compiler.
