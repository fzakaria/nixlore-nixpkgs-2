From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:10:52 +0000
Message-ID: <126990.rc727379823@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727379823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -48,62 +50,111 @@ stdenv.mkDerivation {
> [...]
> +    cp ${ipp-crypto-cve_2020_0551_load}/lib/intel64/libippcp.a lib/linux/intel64/cve_2020_0551_load
> +    chmod a+w lib/linux/intel64/cve_2020_0551_load/libippcp.a
> +
> +    mkdir -p lib/linux/intel64/cve_2020_0551_cf
> +    cp ${ipp-crypto-cve_2020_0551_cf}/lib/intel64/libippcp.a lib/linux/intel64/cve_2020_0551_cf
> +    chmod a+w lib/linux/intel64/cve_2020_0551_cf/libippcp.a
> +
> +    rm -f ./inc/ippcp.h

```suggestion
    rm inc/ippcp.h
```
