From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: switch to python3 fork
Date: Sat, 11 Sep 2021 20:33:06 +0000
Message-ID: <137089.rc706668601@nixpkgs.nixlore.dev>
In-Reply-To: <137089.rc706654839@nixpkgs.nixlore.dev>
References: <137089@nixpkgs.nixlore.dev> <137089.rc706654839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137089#discussion_r706668601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
> @@ -49,11 +49,13 @@ buildPythonApplication rec {
> [...]
> +    PYTHONPATH=$PYTHONPATH:. py.test
> +    runHook postCheck
>    '';
>  
>    meta = with lib; {
> -    homepage    = "https://github.com/kozec/sc-controller";
> +    homepage    = "https://github.com/Ryochan7/sc-controller";
>      # donations: https://www.patreon.com/kozec

It is a comment anyway and we don't have such comments anywhere else.
