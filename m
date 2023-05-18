From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handlr-regex: init at 0.8.5
Date: Thu, 18 May 2023 22:09:49 +0000
Message-ID: <229400.rc1198352217@nixpkgs.nixlore.dev>
In-Reply-To: <229400.patch.9f5d86c40703@nixpkgs.nixlore.dev>
References: <229400@nixpkgs.nixlore.dev> <229400.patch.9f5d86c40703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229400#discussion_r1198352217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/handlr-regex/default.nix b/pkgs/tools/misc/handlr-regex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion \
> +      --zsh assets/completions/_handlr \
> +      --bash assets/completions/handlr \
> +      --fish assets/completions/handlr.fish
> +
> +    mkdir -p $out/share/man/man1

```suggestion
```
