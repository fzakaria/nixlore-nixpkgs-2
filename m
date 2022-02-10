From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update elpi 1.14
Date: Thu, 10 Feb 2022 11:17:59 +0000
Message-ID: <158612.rc803568454@nixpkgs.nixlore.dev>
In-Reply-To: <158612.rc802010720@nixpkgs.nixlore.dev>
References: <158612@nixpkgs.nixlore.dev> <158612.rc802010720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158612#discussion_r803568454
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -6,20 +6,21 @@ with builtins; with lib; let
> [...]
> -    { case = "8.15"; out = "1.12.1"; }
> +    { case = "8.15"; out = "1.13.0"; }
>      { case = "8.14"; out = "1.11.2"; }
>      { case = "8.13"; out = "1.11.1"; }
>      { case = "8.12"; out = "1.8.3_8.12"; }
>      { case = "8.11"; out = "1.6.3_8.11"; }
>    ] null;
> +  release."1.13.0".sha256     = "";

Thanks, I've fixed both hashes.
