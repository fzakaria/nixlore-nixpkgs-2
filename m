From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 11 Jan 2023 16:12:40 +0000
Message-ID: <207211.rc1067186047@nixpkgs.nixlore.dev>
In-Reply-To: <207211.r1244186836@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.r1244186836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1067186047
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16125,4 +16125,10 @@
> [...]
>      githubId = 45833444;
>    };
> +  rubyowo = {
> +    name = "Rei Star";
> +    email = "perhaps-you-know@what-is.ml";
> +    github = "rubyowo";
> +    githubId = 105302757;
> +  };

This is buried deep within the manual (and we should add it to CONTRIBUTING.md too so it's more discoverable for new maintainers...), but additions to `maintainers/maintainter-list.nix` are supposed to be in their own commits titled "maintainers: add [name]": https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
