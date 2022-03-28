From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sam-ba: 2.16 -> 3.5
Date: Mon, 28 Mar 2022 15:39:53 +0000
Message-ID: <162919.rc836572587@nixpkgs.nixlore.dev>
In-Reply-To: <162919.rc836407346@nixpkgs.nixlore.dev>
References: <162919@nixpkgs.nixlore.dev> <162919.rc836407346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162919#discussion_r836572587
X-GitHub-Login: bjornfor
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

Sure, removed.
