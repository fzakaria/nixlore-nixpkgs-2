From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: init at 2.3.1
Date: Wed, 25 May 2022 21:39:18 +0000
Message-ID: <171205.rc882137019@nixpkgs.nixlore.dev>
In-Reply-To: <171205.patch.bbf24b73054f@nixpkgs.nixlore.dev>
References: <171205@nixpkgs.nixlore.dev> <171205.patch.bbf24b73054f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171205#discussion_r882137019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-w"
> +    "-X github.com/okteto/okteto/pkg/config.VersionString=${version}"
> +  ];
> +
> +  tags = [ "osusergo" "netgo" "static_build" ];
> +
> +  postInstall = ''
> +    # Completions

```suggestion
```
