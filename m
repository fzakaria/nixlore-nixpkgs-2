From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 04:57:15 +0000
Message-ID: <120297.rc618937606@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.098977ab6a7c@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.098977ab6a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618937606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11342,4 +11342,16 @@
> [...]
> +  };
> +  rsynnest = {
> +    name = "Roland Synnestvedt";
> +    email = "contact@rsynnest.com";
> +    github = "rsynnest";
> +    githubId = 4392850;
> +  };
>  }

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
