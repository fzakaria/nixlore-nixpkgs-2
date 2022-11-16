From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-dock: init at 0.3.2
Date: Wed, 16 Nov 2022 00:08:09 +0000
Message-ID: <201362.rc1023376502@nixpkgs.nixlore.dev>
In-Reply-To: <201362.patch.159a63471916@nixpkgs.nixlore.dev>
References: <201362@nixpkgs.nixlore.dev> <201362.patch.159a63471916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201362#discussion_r1023376502
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-dock/default.nix b/pkgs/applications/misc/nwg-dock/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorSha256 = "sha256-5vGfWEBiC3ZJzVTHaOPbaaK/9+yg7Nj0mpbJbYpbY/A=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk3 gtk-layer-shell ];
> +
> +  subPackages = [ "." ];
> +

I think this can be omitted.
```suggestion
```
