From: "wilsonehusin" <wilsonehusin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: refactor to build using app.asar
Date: Fri, 26 Feb 2021 17:41:14 +0000
Message-ID: <114322.rc583807726@nixpkgs.nixlore.dev>
In-Reply-To: <114322.rc582695147@nixpkgs.nixlore.dev>
References: <114322@nixpkgs.nixlore.dev> <114322.rc582695147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114322#discussion_r583807726
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -34,23 +34,23 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
>  
>      makeWrapper ${electron}/bin/electron $out/bin/obsidian \
> -      --add-flags $out/share/electron/obsidian.asar
> +      --add-flags $out/share/electron/app.asar

awesome, done! thanks for taking the time to review and explain 😄
