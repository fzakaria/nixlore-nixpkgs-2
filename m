From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Sun, 27 Dec 2020 21:23:38 +0000
Message-ID: <102398.rc549165089@nixpkgs.nixlore.dev>
In-Reply-To: <102398.rc549152020@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.rc549152020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r549165089
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -144,14 +145,17 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "asciidoc-8.6.9";
> +  pname = "asciidoc-py3";

The project/repo is named differently so I thought I'd just rename this. Idk about contribution standards recommending either way, I can change it if the consensus says I should do so
