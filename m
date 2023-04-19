From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: init at 20.0.0
Date: Wed, 19 Apr 2023 10:28:28 +0000
Message-ID: <226983.rc1171143900@nixpkgs.nixlore.dev>
In-Reply-To: <226983.patch.7c1f952db32c@nixpkgs.nixlore.dev>
References: <226983@nixpkgs.nixlore.dev> <226983.patch.7c1f952db32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226983#discussion_r1171143900
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -0,0 +1,22 @@
> +{
> +  callPackage,
> +  openssl,
> +  fetchpatch,
> +  python3,
> +  enableNpm ? true,
> +}: let

```suggestion
{ callPackage, openssl, fetchpatch, python3, enableNpm ? true }:

let
```

I think the formatting should match what's been done for the other versions.
