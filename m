From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 12:46:08 +0000
Message-ID: <177272.rc1270637115@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270635498@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270635498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270637115
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -117,28 +124,106 @@ let
> [...]
>          Whether to check that the `meta` attribute of derivations are correct during evaluation time.
>        '';
>      };
> +
> +    problems =
> +      let
> +        handlerType = types.enum [ "error" "warn" "ignore" ];
> +        problemKindType = types.enum [

Pull requests ^^
I don't think a formal process will be needed here
