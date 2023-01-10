From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 19:29:40 +0000
Message-ID: <209958.rc1066225129@nixpkgs.nixlore.dev>
In-Reply-To: <209958.patch.db08310617b9@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev> <209958.patch.db08310617b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#discussion_r1066225129
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16225,4 +16225,10 @@
> [...]
>      githubId = 45833444;
>    };
> +  RossComputerGuy = {
> +    name = "Tristan Ross";
> +    email = "tristan.ross@midstall.com";
> +    github = "RossComputerGuy";
> +    githubId = 19699320;
> +  };

Quick note since this is buried deep within the manual (maybe we should add it to CONTRIBUTING.md too...), but additions to `maintainers/maintainter-list.nix` are supposed to be in their own commits titled "maintainers: add [name]": https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
