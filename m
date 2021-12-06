From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] put all option docs build flavors on equal footing
Date: Mon, 06 Dec 2021 01:07:24 +0000
Message-ID: <147265.rc762646924@nixpkgs.nixlore.dev>
In-Reply-To: <147265.rc762644265@nixpkgs.nixlore.dev>
References: <147265@nixpkgs.nixlore.dev> <147265.rc762644265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147265#discussion_r762646924
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -161,7 +161,7 @@ let
>  in rec {
>    inherit generatedSources;
>  
> -  inherit (optionsDoc) optionsJSON optionsXML optionsDocBook;
> +  inherit (optionsDoc) optionsAsciiDoc optionsMDDoc optionsJSON optionsDocBook;

might it even make sense to drop asciidoc entirely here? having three two representations of the same data doesn't seem that useful if two of them are just different markup languages
