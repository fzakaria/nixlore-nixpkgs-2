From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falcoctl: init at 0.5.0
Date: Tue, 30 May 2023 11:54:09 +0000
Message-ID: <234648.rc1210161958@nixpkgs.nixlore.dev>
In-Reply-To: <234648.patch.34f8702a4822@nixpkgs.nixlore.dev>
References: <234648@nixpkgs.nixlore.dev> <234648.patch.34f8702a4822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234648#discussion_r1210161958
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/falcoctl/default.nix b/pkgs/applications/networking/cluster/falcoctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "falcoctl";
> +    rev = "v${version}";
> +    hash = "sha256-+6q7U/ipyIuoOPVo+yFuj2r3WAA2AozSqxjj4f5of68=";
> +  };
> +
> +  vendorHash = "sha256-12n5OZtrPSl+XUm+wsaTI5SVfJz/aGEhNQdMyEOGhkw=";
> +
> +  CGO_ENABLED = 0;

```suggestion
```

Same as in https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1186428523
