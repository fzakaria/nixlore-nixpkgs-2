From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: init at 0.157.0
Date: Fri, 12 Aug 2022 15:58:11 +0000
Message-ID: <186309.rc944605537@nixpkgs.nixlore.dev>
In-Reply-To: <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev> <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309#discussion_r944605537
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +
> +  pname = "komga";
> +  version = "0.157.0";
> +  jar = fetchurl {
> +    url = "https://github.com/gotson/${pname}/releases/download/v${version}/${pname}-${version}.jar";
> +    sha256 = "sha256-PkQL61fKplt6h1jcFCIMER+ZfzowDP466dR1AaDHw5Q=";
> +  };

If `buildCommand` is used, this can move to `src`.
