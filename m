From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Sun, 08 Jan 2023 23:19:17 +0000
Message-ID: <209770.rc1064218992@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064218992
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    domain = "notabug.org";
> +    owner = "g0tsu";
> +    repo = "litemdview";
> +    rev = "eacbbc837e";
> +    hash = "sha256-sD0y+/7TogywrvftxEXT1EyBf3BXH9QWbawFVOF8xRc=";
> +  };
> +
> +  buildInputs = [

Some of your current `buildInputs` should be `nativeBuildInputs`, on a first glance at least `autoconf`, `automake`, `pkg-config`.
