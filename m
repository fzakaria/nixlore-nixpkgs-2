From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Fri, 12 Feb 2021 03:19:47 +0000
Message-ID: <112767.rc574968481@nixpkgs.nixlore.dev>
In-Reply-To: <112767.rc574617768@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev> <112767.rc574617768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#discussion_r574968481
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
> @@ -30,6 +43,11 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "STRIP=-s" ];
>    installFlags = [ "DESTDIR=$(out)" ];
>  
> +  postInstall = ''
> +    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*

Thanks, I wasn't aware of this.  Done.
