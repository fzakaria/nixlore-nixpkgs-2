From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grpcio additions
Date: Sun, 23 Jul 2023 11:52:15 +0000
Message-ID: <245001.rc1271433565@nixpkgs.nixlore.dev>
In-Reply-To: <245001.patch.4034c3268d25@nixpkgs.nixlore.dev>
References: <245001@nixpkgs.nixlore.dev> <245001.patch.4034c3268d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245001#discussion_r1271433565
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4513,8 +4513,14 @@ self: super: with self; {
>  
>    grpcio = callPackage ../development/python-modules/grpcio { };
>  
> +  grpcio-channelz = callPackage ../development/python-modules/grpcio-channelz { };
> +
> +  grpcio-health-checking = callPackage ../development/python-modules/grpcio-health-checking { };
> +
>    grpcio-gcp = callPackage ../development/python-modules/grpcio-gcp { };

```suggestion
  grpcio-gcp = callPackage ../development/python-modules/grpcio-gcp { };

  grpcio-health-checking = callPackage ../development/python-modules/grpcio-health-checking { };
```
nit
Besides this, it looks good to me.
