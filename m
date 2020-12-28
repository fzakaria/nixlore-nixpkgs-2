From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Mon, 28 Dec 2020 11:48:05 +0000
Message-ID: <102398.rc549319554@nixpkgs.nixlore.dev>
In-Reply-To: <102398.rc549152020@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.rc549152020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r549319554
X-GitHub-Login: zimbatm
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

I think it's still asciidoc, with the same version numbering scheme. It's just that they used a different repo for the Py3 port.
