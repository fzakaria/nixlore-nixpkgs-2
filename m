From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: init at unstable-2023-09-28
Date: Thu, 28 Sep 2023 16:35:42 +0000
Message-ID: <257673.rc1340413648@nixpkgs.nixlore.dev>
In-Reply-To: <257673.patch.acc74f930f0c@nixpkgs.nixlore.dev>
References: <257673@nixpkgs.nixlore.dev> <257673.patch.acc74f930f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257673#discussion_r1340413648
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "uiua-lang";
> +    repo = "uiua";
> +    rev = "f5cd0bc4f1f2e34c8b75324c23e9b2db3f1c6727";
> +    hash = "sha256-Os9soRokxxlh/+Jd5L0K/NWxiSBc8ILe6MAA92W95LI=";
> +  };
> +
> +  # https://github.com/uiua-lang/uiua/issues/8
> +  cargoLock.lockFile = ./Cargo.lock;

A `Cargo.lock` file was added in a recent commit, so I would recommend updating.
