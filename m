From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 18:11:59 +0000
Message-ID: <126990.rc727380609@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727380609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgxsdk/ipp-crypto.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nasm,
> +  extraCmakeFlags ? []
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "ipp-crypto";
> +  version = "2020_update3";
> +  src = fetchFromGitHub {

```suggestion
  version = "2020_update3";

  src = fetchFromGitHub {
```
