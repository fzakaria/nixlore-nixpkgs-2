From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 13:32:22 +0000
Message-ID: <181347.rc920083223@nixpkgs.nixlore.dev>
In-Reply-To: <181347.patch.f845f176dae9@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.patch.f845f176dae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r920083223
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aesmd.nix b/nixos/tests/aesmd.nix
> @@ -1,7 +1,7 @@
>  import ./make-test-python.nix ({ pkgs, lib, ... }: {
>    name = "aesmd";
>    meta = {
> -    maintainers = with lib.maintainers; [ veehaitch ];
> +    maintainers = with lib.maintainers; [ veehaitch rvolosatovs ];

Thanks, highly appreciated!
