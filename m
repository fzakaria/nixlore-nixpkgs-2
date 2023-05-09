From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: 2022.08 -> 2023.04
Date: Tue, 09 May 2023 19:50:30 +0000
Message-ID: <230938.rc1189068184@nixpkgs.nixlore.dev>
In-Reply-To: <230938.patch.4690a4f450dc@nixpkgs.nixlore.dev>
References: <230938@nixpkgs.nixlore.dev> <230938.patch.4690a4f450dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230938#discussion_r1189068184
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -37,16 +46,19 @@ in stdenv.mkDerivation rec {
>    dontBuild = true;
>  
>    installPhase = ''
> +    # like ln -s but checks that the pointee exists

Which one doesn't?
