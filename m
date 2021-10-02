From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmu: init at 1.0.3
Date: Sat, 02 Oct 2021 23:14:33 +0000
Message-ID: <140185.rc720740538@nixpkgs.nixlore.dev>
In-Reply-To: <140185.patch.fdd097caaf7a@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev> <140185.patch.fdd097caaf7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185#discussion_r720740538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -59,6 +59,7 @@ mapAliases ({
>    prompt_toolkit = prompt-toolkit;
>    pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
>    pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
> +  pysmu = libsmu; # added 2021-09-19

We only add aliases when renaming packages.

```suggestion
```
