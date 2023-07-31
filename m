From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flax: fix build
Date: Mon, 31 Jul 2023 04:32:30 +0000
Message-ID: <245792.rc1278783315@nixpkgs.nixlore.dev>
In-Reply-To: <245792.rc1278635254@nixpkgs.nixlore.dev>
References: <245792@nixpkgs.nixlore.dev> <245792.rc1278635254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245792#discussion_r1278783315
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "x86_64-linux" = "manylinux_2_17_x86_64.manylinux2014_x86_64";
> +    "aarch64-darwin" = "macosx_11_0_arm64";
> +  };
> +  hashes = {
> +    "310-x86_64-linux" = "sha256-Zuy2zBLV950CMbdtpLNpIWqnXHw2jkjrZG48eGtm42w=";
> +    "311-x86_64-linux" = "sha256-Bg5j8QB5z8Ju4bEQsZDojJHTJ4UoQF1pkd4ma83Sc/s=";
> +    "310-aarch64-darwin" = "sha256-6Tta4ru1TnobFa4FXWz8fm9rAxF0G09Y2Pj/KaQPVnE=";
> +    "311-aarch64-darwin" = "sha256-Sb0tv9ZPQJ4n9b0ybpjJWpreQPZvSC5Sd7CXuUwHCn0=";

I don't have an x86_64-darwin machine to test with
