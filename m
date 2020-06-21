From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Sun, 21 Jun 2020 15:17:41 +0000
Message-ID: <89444.rc443229613@nixpkgs.nixlore.dev>
In-Reply-To: <89444.patch.45d5dc2aa928@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.patch.45d5dc2aa928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r443229613
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
> @@ -14,11 +14,14 @@ let
>    };
>  in with python.pkgs; buildPythonApplication rec {
>    pname = "pinnwand";
> -  version = "1.1.2";
> +  version = "v1.1.3";

```suggestion
  version = "1.1.3";
```
