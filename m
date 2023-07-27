From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Thu, 27 Jul 2023 05:22:26 +0000
Message-ID: <245476.rc1275745020@nixpkgs.nixlore.dev>
In-Reply-To: <245476.patch.1a5e7012a09b@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev> <245476.patch.1a5e7012a09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1275745020
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/catppuccin-catwalk/default.nix b/pkgs/development/tools/misc/catppuccin-catwalk/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pillow
> +  ];
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];

```suggestion
  nativeBuildInputs = with python3.pkgs; [
    poetry-core
  ];

  propagatedBuildInputs = with python3.pkgs; [
    pillow
  ];
```
Usually, `nativeBuildInputs` come first.
