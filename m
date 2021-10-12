From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:12:14 +0000
Message-ID: <126990.rc727380747@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727380747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "ipp-crypto";
> +  version = "2020_update3";
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "ipp-crypto";
> +    rev = "ipp-crypto_2020_update3";

```suggestion
    rev = "ipp-crypto_${version}";
```
