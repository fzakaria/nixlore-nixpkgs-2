From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 28 Dec 2022 02:07:13 +0000
Message-ID: <207108.rc1058014010@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1058014010
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-monitored.nix b/nixos/tests/nix-monitored.nix
> @@ -0,0 +1,30 @@
> [...]
> +  {
> +    name = "nix-monitored";
> +    nodes.machine = { pkgs, ... }: {
> +      environment.systemPackages = with pkgs; [ expect ];
> +      nix.monitored.enable = true;
> +    };
> +    testScript = ''
> +      start_all()

```suggestion
      start_all()

```
