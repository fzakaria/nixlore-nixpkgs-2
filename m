From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-desktop-manager: 0.9.1 -> 2022.5, rename to RESP.app
Date: Fri, 11 Nov 2022 10:38:40 +0000
Message-ID: <200557.rc1020098532@nixpkgs.nixlore.dev>
In-Reply-To: <200557.patch.9fee934b09e3@nixpkgs.nixlore.dev>
References: <200557@nixpkgs.nixlore.dev> <200557.patch.9fee934b09e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200557#discussion_r1020098532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    "src/resp.pro"
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  postInstall = ''
> +    buildPythonPath "$out $pythonPath"
> +    wrapProgram $out/bin/resp \

Isn't this double wrapping?
