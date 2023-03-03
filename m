From: "aaronArinder" <aaronArinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tvbrowser: clean up derivation file
Date: Fri, 03 Mar 2023 22:38:29 +0000
Message-ID: <219386.rc1125090623@nixpkgs.nixlore.dev>
In-Reply-To: <219386.rc1124971693@nixpkgs.nixlore.dev>
References: <219386@nixpkgs.nixlore.dev> <219386.rc1124971693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219386#discussion_r1125090623
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -40,27 +39,28 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/share/${pname}
> -    cp -R runtime/tvbrowser_linux/* $out/share/${pname}
> +    mkdir -p $out/share/tvbrowser

howdy, i think you've the wrong aaron?
