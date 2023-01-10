From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zimfw: init at 1.11.0
Date: Tue, 10 Jan 2023 19:36:44 +0000
Message-ID: <208919.rc1066232928@nixpkgs.nixlore.dev>
In-Reply-To: <208919.patch.c96efc9d4487@nixpkgs.nixlore.dev>
References: <208919@nixpkgs.nixlore.dev> <208919.patch.c96efc9d4487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208919#discussion_r1066232928
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6730,6 +6730,12 @@
> [...]
>      name = "Jocelyn Thode";
>    };
> +  joedevivo = {
> +    email = "55951+joedevivo@users.noreply.github.com";
> +    github = "joedevivo";
> +    githubId = 55951;
> +    name = "Joe DeVivo";
> +  };

This is buried deep within the manual (and we should maybe add it to CONTRIBUTING.md too...), but additions to `maintainers/maintainter-list.nix` are supposed to be in their own commits titled "maintainers: add [name]": https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
