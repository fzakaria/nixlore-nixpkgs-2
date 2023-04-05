From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evcc: 0.114.1 -> 0.115.0; enumer: 1.5.7 -> 1.5.8
Date: Wed, 05 Apr 2023 22:07:38 +0000
Message-ID: <224363.rc1159072465@nixpkgs.nixlore.dev>
In-Reply-To: <224363.patch.1e67c00b61d8@nixpkgs.nixlore.dev>
References: <224363@nixpkgs.nixlore.dev> <224363.patch.1e67c00b61d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224363#discussion_r1159072465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/enumer/default.nix b/pkgs/tools/misc/enumer/default.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = "enumer";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-2fVWrrWOiCtg7I3Lul2PgQ2u/qDEDioPSB61Tp0rfEo=";
> +    hash = "sha256-+YTsXYWVmJ32V/Eptip3WAiqIYv+6nqbdph0K2XzLdc=";
>    };
>  
> -  vendorSha256 = "sha256-BmFv0ytRnjaB7z7Gb+38Fw2ObagnaFMnMhlejhaGxsk=";
> +  vendorSha256 = "sha256-+dCitvPz2JUbybXVJxUOo1N6+SUPCSjlacL8bTSlb7w=";

```suggestion
  vendorHash = "sha256-+dCitvPz2JUbybXVJxUOo1N6+SUPCSjlacL8bTSlb7w=";
```
