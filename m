From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: 1.2.7-0 -> 1.2.9.0
Date: Wed, 23 Mar 2022 01:25:40 +0000
Message-ID: <164903.rc832758575@nixpkgs.nixlore.dev>
In-Reply-To: <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
References: <164903@nixpkgs.nixlore.dev> <164903.patch.981cabb1a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164903#discussion_r832758575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -9,15 +9,15 @@ let
> [...]
> +      sha256 = "ac23c9a435818955e7882ab06380adf346203ff4e45f384b40e84b8b29642f07";
>      };
>      "x86_64-linux" = fetchurl {
>        url = "https://download.brother.com/welcome/dlf104033/${pname}-${version}.amd64.deb";
> -      sha256 = "867bd88ab0d90f8e9391dc8127385095127e533cb6bd2d5d13449df602b165ae";
> +      sha256 = "4ec23ff4b457323ae778e871a0f1abcc1848ea105af17850b57f7dcaddcfd96d";
>      };
>    }."${stdenv.hostPlatform.system}";

```suggestion
  }."${stdenv.hostPlatform.system}" or throw "Unsupported system: ${stdenv.system}";
```
