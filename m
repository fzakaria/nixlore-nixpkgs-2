From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Thu, 05 Nov 2020 03:44:07 +0000
Message-ID: <102766.rc517775501@nixpkgs.nixlore.dev>
In-Reply-To: <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r517775501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -393,6 +395,8 @@ rec {
>          then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "wasi";                       }
>        else if (elemAt l 2 == "redox")
>          then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "redox";                      }
> +      else if (elemAt l 2 == "mmixware")
> +        then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "none";                       }

mmixware
```suggestion
        then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "mmixware";                   }
```
