From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.26.0 -> 1.27.0
Date: Tue, 10 Jan 2023 11:54:44 +0000
Message-ID: <207595.rc1065695764@nixpkgs.nixlore.dev>
In-Reply-To: <207595.rc1065592524@nixpkgs.nixlore.dev>
References: <207595@nixpkgs.nixlore.dev> <207595.rc1065592524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207595#discussion_r1065695764
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
> @@ -9,16 +9,16 @@ in
> [...]
> +    sha256 = "sha256-QvU1Y3syr6PZbTRebbZF4sEzI4lIj1enJe2F/gGfvQM=";
>    };
>  
> -  cargoSha256 = "sha256-IfseODaoqlPNBlVjS+9+rKXAOq29TgULMA/ogmqg0NA=";
> +  cargoSha256 = "sha256-lylRGg5pzJ4sBS3bY4ObMoJ5s5kakMLTtq1VOnmS5HM=";
>  
>    postPatch = ''
>      # Upstream specifies 1.57; nixpkgs has 1.56 which also produces a working

I still get the same sha256 hash:

```
buildPhase completed in 40 seconds
installing
post-installation fixup
strip is /nix/store/fb4rdxr69sy1vsi98z3njxjzdq3rj3ah-clang-wrapper-11.1.0/bin/strip
patching script interpreter paths in /nix/store/v3m42sgcggyqpw2qxa6jhrspwhfbqx5s-vaultwarden-1.27.0-vendor.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/n74igyznvvvsn4n8yns3zsssas1zjwzw-vaultwarden-1.27.0-vendor.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-lylRGg5pzJ4sBS3bY4ObMoJ5s5kakMLTtq1VOnmS5HM=
error: 1 dependencies of derivation '/nix/store/04lbwafpi7ygbbzfkccvy3bckaqh7ll9-vaultwarden-1.27.0.drv' failed to build
```

So I'm not sure what do you mean is not true anymore. Could you please elaborate ?
