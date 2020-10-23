From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goreleaser: init at 0.145.0
Date: Fri, 23 Oct 2020 07:08:07 +0000
Message-ID: <101049.rc510678156@nixpkgs.nixlore.dev>
In-Reply-To: <101049.patch.0e195e526216@nixpkgs.nixlore.dev>
References: <101049@nixpkgs.nixlore.dev> <101049.patch.0e195e526216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101049#discussion_r510678156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.builtBy=nixpkgs"
> +  ];
> +
> +  doCheck = false;

```suggestion
  # tests expect the source files to be a build repo
  doCheck = false;
```

Or something similar.
