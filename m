From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Mon, 21 Jun 2021 19:47:27 +0000
Message-ID: <127479.rc655659217@nixpkgs.nixlore.dev>
In-Reply-To: <127479.rc654981799@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.rc654981799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r655659217
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/btrbk.nix b/nixos/tests/btrbk.nix
> @@ -0,0 +1,108 @@
> [...]
> +    meta = with pkgs.lib; {
> +      maintainers = with maintainers; [ symphorien ];
> +    };
> +
> +    nodes = {
> +      archive = { ... }: {
> +        environment.systemPackages = with pkgs; [ btrfs-progs ];
> +        environment.etc."btrbk_key".text = privateKey;

done
