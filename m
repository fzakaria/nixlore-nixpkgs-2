From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 16:57:37 +0000
Message-ID: <128027.rc658909464@nixpkgs.nixlore.dev>
In-Reply-To: <128027.rc658742344@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev> <128027.rc658742344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#discussion_r658909464
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
> @@ -56,7 +58,7 @@ stdenv.mkDerivation rec {
>      (makeDesktopItem {
>        name = "Protege";
>        desktopName = "Protege Desktop";
> -      icon = "protege.ico";
> +      icon = "protege";

I committed the StartupWMClass modification, but my graphical environment doesn't pick the additional config up (probably because of its non-compliance). Please, let me know if it looks correct on your end.
