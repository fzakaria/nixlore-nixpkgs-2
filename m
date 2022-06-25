From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: init at 0.10.1
Date: Sat, 25 Jun 2022 18:03:39 +0000
Message-ID: <178898.rc906709332@nixpkgs.nixlore.dev>
In-Reply-To: <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
References: <178898@nixpkgs.nixlore.dev> <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178898#discussion_r906709332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pixelorama/default.nix b/pkgs/applications/editors/pixelorama/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    godot-headless
> +    godot-export-templates
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME="$(pwd)"

```suggestion
    export HOME="$(mktemp -d)"
```
