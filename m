From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Sun, 30 Apr 2023 01:46:14 +0000
Message-ID: <228002.rc1181150543@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181150543
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -0,0 +1,84 @@
> [...]
> +      description = lib.mdDoc "The directory where Kavita stores its state.";
> +    };
> +
> +    tokenKeyFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = lib.mdDoc ''
> +        A file containing the TokenKey, a secret with at 128+ bits. One can be
> +        generated with `head -c 32 /dev/urandom | base64`.

```suggestion
        A file containing the TokenKey, a secret with at 128+ bits. 
        It can be generated with `head -c 32 /dev/urandom | base64`.
```
