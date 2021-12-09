From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xrdp: add confDir option
Date: Thu, 09 Dec 2021 18:52:40 +0000
Message-ID: <149860.rc766066430@nixpkgs.nixlore.dev>
In-Reply-To: <149860.patch.1906561f8db6@nixpkgs.nixlore.dev>
References: <149860@nixpkgs.nixlore.dev> <149860.patch.1906561f8db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149860#discussion_r766066430
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -97,6 +97,11 @@ in
>          '';
>        };
>  
> +      confDir = mkOption {
> +        type = types.package;

```suggestion
        type = types.path;
```
