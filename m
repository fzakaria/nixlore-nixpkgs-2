From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Sun, 08 Oct 2023 12:31:47 +0000
Message-ID: <259340.rc1349689516@nixpkgs.nixlore.dev>
In-Reply-To: <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1349689516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "5.6";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${builtins.replaceStrings ["."] ["-"] version}.zip";
> +    hash = "sha256-Yox1QdSGmWtvmE9PcCzsfLOn/ZWdPocQQZK8PpRmILw=";
> +  };
> +
> +  patches = [ ./tkdiff.patch ];

Why do we need this patch? A reason is missing
