From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 07:01:18 +0000
Message-ID: <100066.rc502875435@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502833007@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502833007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502875435
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -59,7 +172,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ]
>      ++ optionals (scriptingSupport)
> -      [ python.pkgs.wrapPython ];
> +    [ python.pkgs.wrapPython ];
>  
>    # wrapGAppsHook added the equivalent to ${base}/share
>    # though i noticed no difference without it

i wasn't emulating wrapGAppsHook, since that misbehaves
