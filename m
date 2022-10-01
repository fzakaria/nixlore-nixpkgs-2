From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaps: 0.9.0 -> 0.9.1
Date: Sat, 01 Oct 2022 11:43:19 +0000
Message-ID: <193504.rc985089651@nixpkgs.nixlore.dev>
In-Reply-To: <193504.patch.f2001faceaca@nixpkgs.nixlore.dev>
References: <193504@nixpkgs.nixlore.dev> <193504.patch.f2001faceaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193504#discussion_r985089651
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/leaps/default.nix b/pkgs/development/tools/leaps/default.nix
> @@ -1,24 +1,26 @@
> [...]
>      repo = "leaps";
> -    sha256 = "1bzas7ixyfsfh81lnvplhx59yghkmnmy5p7jv9rnwp219dwbylpz";
>      rev = "v${version}";
> +    sha256 = "sha256-9AYE8+K6B6/odwNR+UhTTqmJ1RD6HhKvtC3WibWUZic=";
>    };
>  
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "sha256-vEAOidGdygPnL5SzQB+hrJXSKB7tZw/jjpITroM4E/w=";

```suggestion
  proxyVendor = true; # darwin/linux hash mismatch
  vendorSha256 = "sha256-0dwUOoV2bxPB+B6CKxJPImPIDlBMPcm0AwEMrVUkALc=";
```
