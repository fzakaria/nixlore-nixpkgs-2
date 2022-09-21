From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: switch to hash/vendorHash
Date: Wed, 21 Sep 2022 11:21:54 +0000
Message-ID: <192193.rc976383796@nixpkgs.nixlore.dev>
In-Reply-To: <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
References: <192193@nixpkgs.nixlore.dev> <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192193#discussion_r976383796
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -28,14 +28,14 @@ Options:
> 
>    * --force: Force the update even if the version matches.
>    * --no-build: Don't build provider
> -  * --vendor-sha256 <sha256>: Override the SHA256 or "null".
> +  * --vendor-hash <sha256>: Override the SHA256 or "null".

```suggestion
  * --vendor-hash <SRI-hash>: Override the SHA256 or "null".
```
