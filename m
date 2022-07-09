From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 15:02:22 +0000
Message-ID: <180299.rc917277147@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917277147
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-${dist.shortName}-${dist.arch}.zip";
> +    sha256 = dist.sha256;
> +  };
> +
> +  sourceRoot = ".";
> +  unpackCmd = "unzip bun-${dist.shortName}-${dist.arch}.zip";

this line shouldn't be necessary
