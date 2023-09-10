From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Sun, 10 Sep 2023 22:46:31 +0000
Message-ID: <232392.rc1320877561@nixpkgs.nixlore.dev>
In-Reply-To: <232392.patch.abb941f20b58@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev> <232392.patch.abb941f20b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#discussion_r1320877561
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6333,6 +6333,12 @@
> [...]
>      name = "Gaute Ravndal";
>    };
> +  gray-heron = {
> +    email = "ave+nix@cezar.info";
> +    github = "gray-heron";
> +    githubId = 7032646;
> +    name = "Cezary Siwek";
> +  };

Please split this change into a commit titled `maintainers: add gray-heron`
