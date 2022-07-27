From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 27 Jul 2022 22:07:09 +0000
Message-ID: <183099.rc931620166@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931620166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-JMhd2XdbjEN6SUzFgcBHd/dStiuYeXXis6pfijSfUso=";
> +  };
> +
> +  patches = [
> +    # Add compatibility with cryptography 37 (https://github.com/NXPmicro/spsdk/pull/43)
> +    (fetchpatch {
> +      url = "https://github.com/NXPmicro/spsdk/commit/a85b854de1093de593d27fa64de442224ab2e0fd.patch";

```suggestion
      name = "cryptography-37-compat.patch";
      url = "https://github.com/NXPmicro/spsdk/commit/a85b854de1093de593d27fa64de442224ab2e0fd.patch";
```
