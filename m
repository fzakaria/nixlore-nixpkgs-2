From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Sun, 08 Oct 2023 12:31:08 +0000
Message-ID: <259340.rc1349689443@nixpkgs.nixlore.dev>
In-Reply-To: <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1349689443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  buildInputs = [ tk ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +

If this doesn't break things, we don't need to disable it
