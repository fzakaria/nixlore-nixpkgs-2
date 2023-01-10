From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 19:46:11 +0000
Message-ID: <209638.rc1066245386@nixpkgs.nixlore.dev>
In-Reply-To: <209638.patch.4e852c5791a1@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.patch.4e852c5791a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1066245386
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4176,6 +4176,12 @@
> [...]
>      name = "Leon Kowarschick";
>    };
> +  elnudev = {
> +    email = "elnu@elnu.com";
> +    github = "elnudev";
> +    githubId = 9874955;
> +    name = "Elnu";
> +  };

This is buried deep within the manual (and we should maybe add it to CONTRIBUTING.md too...), but additions to `maintainers/maintainter-list.nix` are supposed to be in their own commits titled "maintainers: add [name]": https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
