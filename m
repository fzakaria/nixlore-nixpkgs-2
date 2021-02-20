From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: 1.2 -> 1.3.5
Date: Sat, 20 Feb 2021 19:26:11 +0000
Message-ID: <113813.rc579697976@nixpkgs.nixlore.dev>
In-Reply-To: <113813.rc579696605@nixpkgs.nixlore.dev>
References: <113813@nixpkgs.nixlore.dev> <113813.rc579696605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113813#discussion_r579697976
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -23,16 +23,20 @@ mkDerivation rec {
> [...]
>    ];
>  
>    qtWrapperArgs = [
>      "--prefix PATH : ${xdg-utils}/bin"
>    ];
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

Looking at other derivations, doesn't seem so.
