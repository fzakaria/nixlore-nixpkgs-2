From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 21:07:31 +0000
Message-ID: <241690.rc1254920295@nixpkgs.nixlore.dev>
In-Reply-To: <241690.patch.12cb2b0b4034@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.patch.12cb2b0b4034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1254920295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -0,0 +1,379 @@
> +/*
> +  Manages /etc/nix.conf.
> +
> +  See also
> +   - ./nix-channel.nix
> +   - ./flakes.nix
> +   - ./nix-remote-build.nix

```suggestion
   - ./flakes.nix
   - ./nix-channel.nix
   - ./nix-remote-build.nix
```
