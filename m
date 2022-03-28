From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sam-ba: 2.16 -> 3.5
Date: Mon, 28 Mar 2022 13:04:44 +0000
Message-ID: <162919.rc836407346@nixpkgs.nixlore.dev>
In-Reply-To: <162919.patch.d9e7d63cc53f@nixpkgs.nixlore.dev>
References: <162919@nixpkgs.nixlore.dev> <162919.patch.d9e7d63cc53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162919#discussion_r836407346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sam-ba/default.nix b/pkgs/tools/misc/sam-ba/default.nix
> @@ -1,51 +1,45 @@
> [...]
> +    (python3.withPackages (ps: [ps.pyserial]))
> +  ];
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  # Pre-built binary package.
> +  dontConfigure = true;
> +  dontBuild = true;

If those don't break anything please leave them enabled?
