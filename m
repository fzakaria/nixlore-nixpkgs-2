From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Tue, 06 Jul 2021 11:40:55 +0000
Message-ID: <129388.rc664477983@nixpkgs.nixlore.dev>
In-Reply-To: <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r664477983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +, python3
> +}:
> +let
> +  intelTools = rec {
> +    version = "2.13";
> +    url = "https://download.01.org/intel-sgx/sgx-linux/${version}";
> +    src = fetchurl {
> +      url = "${url}/as.ld.objdump.gold.r3.tar.gz";

```suggestion
    src = fetchurl {
      url = "https://download.01.org/intel-sgx/sgx-linux/${version}/as.ld.objdump.gold.r3.tar.gz";
```
