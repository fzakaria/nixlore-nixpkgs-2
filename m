From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.112.0
Date: Sun, 27 Aug 2023 18:38:35 +0000
Message-ID: <243808.rc1306705791@nixpkgs.nixlore.dev>
In-Reply-To: <243808.patch.3ab9266b359e@nixpkgs.nixlore.dev>
References: <243808@nixpkgs.nixlore.dev> <243808.patch.3ab9266b359e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243808#discussion_r1306705791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/qsv/default.nix b/pkgs/tools/text/qsv/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    "apply"
> +    "fetch"
> +    "foreach"
> +    "generate"
> +    "polars"
> +  ];
> +
> +  cargoSha256 = "sha256-8JDlQyHzP/xGNEIHAveyJ7DhA9t7h3O9F+libOT4f+A=";

```suggestion
  cargoHash = "sha256-8JDlQyHzP/xGNEIHAveyJ7DhA9t7h3O9F+libOT4f+A=";
```
