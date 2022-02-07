From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:47:06 +0000
Message-ID: <140777.rc800529538@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800529538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fdkaac/default.nix b/pkgs/development/ocaml-modules/fdkaac/default.nix
> @@ -21,7 +21,7 @@ buildDunePackage rec {
>      description = "OCaml binding for the fdk-aac library";
>      inherit (src.meta) homepage;
>      license = lib.licenses.gpl2Only;
> -    maintainers = [ lib.maintainers.vbgl ];
> +    maintainers = [ lib.maintainers.vbgl lib.maintainers.dandellion ];

```suggestion
    maintainers = with lib.maintainers; [ vbgl dandellion ];
```
