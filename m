From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.14.5 -> 1.15.0
Date: Thu, 01 Oct 2020 14:34:28 +0000
Message-ID: <98070.rc498293088@nixpkgs.nixlore.dev>
In-Reply-To: <98070.patch.6af02cf04062@nixpkgs.nixlore.dev>
References: <98070@nixpkgs.nixlore.dev> <98070.patch.6af02cf04062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98070#discussion_r498293088
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -1,21 +1,21 @@
> [...]
>        };
>      };
>    };
>  
>  in python.pkgs.buildPythonApplication rec {
>    pname = "esphome";
> -  version = "1.14.5";
> +  version = "1.15.0";

Please refresh, 1.15.2 is out.
