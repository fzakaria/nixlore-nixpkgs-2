From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humioctl: init at 0.25.0
Date: Wed, 29 Jul 2020 17:38:13 +0000
Message-ID: <93839.rc462472085@nixpkgs.nixlore.dev>
In-Reply-To: <93839.patch.ea15ee2d4bd8@nixpkgs.nixlore.dev>
References: <93839@nixpkgs.nixlore.dev> <93839.patch.ea15ee2d4bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93839#discussion_r462472085
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4669,6 +4669,12 @@
> [...]
>      }];
>    };
> +  lucperkins = {
> +    email = "lucperkins@gmail.com";
> +    github = "lucperkins";
> +    githubId = 1523104;
> +    name = "Luc Perkins";
> +  };

This should be in a separate commit:


`maintainers: add lucperkins`
