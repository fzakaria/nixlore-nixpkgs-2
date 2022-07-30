From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 16:08:32 +0000
Message-ID: <167388.rc933853153@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933707117@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933707117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933853153
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +            target = false;
> +          };
> +
> +          dpi = 1500;
> +
> +          buttons = [
> +            {
> +              cid = "0x53";

Applying your patch from the other thread resolves this. (also added a bit more)

```nix
nix-repl> :l .
nix-repl> :b (formats.libconfig {}).generate "test" example
https://i.ckie.dev/hPpbjIA.txt (browser default is tab width 8)
