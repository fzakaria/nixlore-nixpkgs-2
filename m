From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: add manpage
Date: Fri, 11 Mar 2022 21:55:55 +0000
Message-ID: <163688.rc825139314@nixpkgs.nixlore.dev>
In-Reply-To: <163688.rc825116437@nixpkgs.nixlore.dev>
References: <163688@nixpkgs.nixlore.dev> <163688.rc825116437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163688#discussion_r825139314
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -43,6 +45,9 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    postInstall = ''
> +    mandown $src/docs/MANPAGE.md > ./zellij.1
> +    installManPage ./zellij.1

Thanks! I wasn't sure abut that.
