From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Mon, 04 Jan 2021 08:05:47 +0000
Message-ID: <102398.rc551164769@nixpkgs.nixlore.dev>
In-Reply-To: <102398.rc549152020@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.rc549152020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r551164769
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

Alright, fixed that and rebased to current staging
