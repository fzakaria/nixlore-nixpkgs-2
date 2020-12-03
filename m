From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Convert urxvt documentation to common mark
Date: Thu, 03 Dec 2020 03:15:43 +0000
Message-ID: <105725.rc534636525@nixpkgs.nixlore.dev>
In-Reply-To: <105725.patch.e02342fa5d2d@nixpkgs.nixlore.dev>
References: <105725@nixpkgs.nixlore.dev> <105725.patch.e02342fa5d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105725#discussion_r534636525
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/urxvt.section.md b/doc/builders/packages/urxvt.section.md
> @@ -0,0 +1,71 @@
> [...]
> +    plugins = (builtins.attrValues availablePlugins) ++ [ custom-plugin ];
> +  };
> +}
> +```
> +
> +To get a list of all the plugins available, open the Nix REPL and run
> +
> +```nix

```suggestion
```ShellSession
```
