From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprocs: init at 0.2.2
Date: Mon, 23 May 2022 14:10:03 +0000
Message-ID: <174096.rc879503059@nixpkgs.nixlore.dev>
In-Reply-To: <174096.rc879462539@nixpkgs.nixlore.dev>
References: <174096@nixpkgs.nixlore.dev> <174096.rc879462539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174096#discussion_r879503059
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4519,6 +4519,12 @@
> [...]
>      }];
>    };
> +  GaetanLepage = {
> +    email = "gaetan@glepage.com";
> +    github = "GaetanLepage";
> +    githubId = 33058747;
> +    name = "Gaetan Lepage";
> +  };

You should only have two commits, one for maintainer and the other for adding the package. To do so you can either use git rebase or git reset, make new commits and force push them.
