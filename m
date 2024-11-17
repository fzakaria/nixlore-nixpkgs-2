From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprime-primenet: init at 30.19
Date: Sun, 17 Nov 2024 17:43:08 +0000
Message-ID: <242600.rc1845547413@nixpkgs.nixlore.dev>
In-Reply-To: <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
References: <242600@nixpkgs.nixlore.dev> <242600.patch.c34cb0963d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242600#discussion_r1845547413
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprime-primenet/package.nix b/pkgs/by-name/mp/mprime-primenet/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      sha256 = "ccd48d2ceebfe583003dbf8ff1dca8d744e98bf7ed4124e482bd6a3a06eaf507";
> +    };
> +    x86_64-darwin = {
> +      version = "30.19b14";
> +      target = "MacOSX";
> +      sha256 = "520dbf6e6dbd6184626bfae02e8e2d8ba4d4ab081d138a73a3852f08ece1ea6a";
> +    };
> +  }."${stdenv.hostPlatform.system}"

Add or (throw ...) to avoid evaluation failing
