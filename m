From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilator: 4.210 -> 4.218
Date: Sat, 29 Jan 2022 01:05:10 +0000
Message-ID: <157122.rc794975147@nixpkgs.nixlore.dev>
In-Reply-To: <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev> <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122#discussion_r794975147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,25 +1,31 @@
> [...]
> +  nativeBuildInputs = [ flex bison python3 autoconf ];
>  
>    # these tests need some interpreter paths patched early on...
>    # see https://github.com/NixOS/nix/issues/1205
>    doCheck = false;
>    checkTarget = "test";
>  
> +  preConfigurePhases = ''

```suggestion
  preConfigure = ''
```
