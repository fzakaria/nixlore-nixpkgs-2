From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: use sparse checkouts for smaller downloads
Date: Sat, 29 Jan 2022 23:50:42 +0000
Message-ID: <156342.rc795105569@nixpkgs.nixlore.dev>
In-Reply-To: <156342.patch.233931b7a350@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev> <156342.patch.233931b7a350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342#discussion_r795105569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/noto-fonts.nix b/nixos/tests/noto-fonts.nix
> @@ -0,0 +1,44 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {
> +  name = "noto-fonts";
> +  meta = {
> +    maintainers = with lib.maintainers; [ nickcao ];

```suggestion
    maintainers = with lib.maintainers; [ midchildan ];
```
