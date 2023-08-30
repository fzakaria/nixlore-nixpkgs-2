From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 10:48:10 +0000
Message-ID: <251015.rc1310074654@nixpkgs.nixlore.dev>
In-Reply-To: <251015.rc1309838271@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.rc1309838271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1310074654
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  sourceRoot = "source/Quark";
> +
> +  patches = [
> +    ./make-deterministic.patch
> +    ./remove-pom-jfx.patch
> +    ./put-config-in-home.patch

True, I'll see what I can do about it.
