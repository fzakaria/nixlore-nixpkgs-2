From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Sun, 17 Jan 2021 13:17:27 +0000
Message-ID: <109626.rc559180302@nixpkgs.nixlore.dev>
In-Reply-To: <109626.patch.5f1d10550590@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev> <109626.patch.5f1d10550590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#discussion_r559180302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/impure-cmds/default.nix b/pkgs/os-specific/darwin/impure-cmds/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      };
> +    } ''
> +      if ! [ -x ${path} ]; then
> +        echo Cannot find command ${path}
> +        exit 1
> +      fi
> +
> +      echo $path

```suggestion
```

I think this is left from debugging, right?
