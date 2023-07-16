From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Sun, 16 Jul 2023 10:22:25 +0000
Message-ID: <243638.rc1264655861@nixpkgs.nixlore.dev>
In-Reply-To: <243638.rc1264587724@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.rc1264587724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1264655861
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  patches = [
> +    ./go_generate_cflags.patch
> +  ];
> +
> +  vendorHash = null;
> +
> +  CGO_ENABLED = 1;

For my personal knowledge, why should it be in env? I don't find any derivation using this declaration.
