From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 18:39:31 +0000
Message-ID: <180557.rc917058340@nixpkgs.nixlore.dev>
In-Reply-To: <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r917058340
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,35 @@
> [...]
> +
> +  /*
> +    Return attribute set of packages from overlay
> +
> +    Type: callOverlay :: (pkgs -> pkgs -> attrs) -> attrs
> +
> +    Example:
> +      evalOverlay (final: prev: { a = 42; })

```suggestion
      callOverlay (final: prev: { a = 42; })
```
same below
