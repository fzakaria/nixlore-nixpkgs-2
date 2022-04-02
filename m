From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Sat, 02 Apr 2022 22:38:33 +0000
Message-ID: <166894.rc841127064@nixpkgs.nixlore.dev>
In-Reply-To: <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev> <166894.patch.1b4b16e1bdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#discussion_r841127064
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/envoy.nix b/nixos/tests/envoy.nix
> @@ -0,0 +1,36 @@
> [...]
> +  name = "envoy";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ cameronnemo ];
> +  };
> +
> +  nodes.machine = { pkgs, ... }: {
> +    environment.systemPackages = [ ];
> +

```suggestion
```
