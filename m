From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Fri, 25 Sep 2020 22:32:11 +0000
Message-ID: <98785.rc495285014@nixpkgs.nixlore.dev>
In-Reply-To: <98785.patch.899a563bbec3@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.patch.899a563bbec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495285014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -520,6 +520,12 @@
> [...]
>      name = "Andres Loeh";
>    };
> +  andresilva = {
> +    email = "andre.beat@gmail.com";
> +    github = "andresilva";
> +    githubId = 123550;
> +    name = "André Silva";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
