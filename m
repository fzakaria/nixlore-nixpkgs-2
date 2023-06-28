From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Wed, 28 Jun 2023 14:36:13 +0000
Message-ID: <239739.rc1245329036@nixpkgs.nixlore.dev>
In-Reply-To: <239739.patch.541797bedc0f@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.patch.541797bedc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1245329036
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5960,6 +5960,12 @@
> [...]
>      name = "Roman Kretschmer";
>    };
> +  goatchurch = {
> +    email = "julian@goatchurch.org.uk";
> +    github = "goatchurchprime";
> +    githubId = 677254;
> +    name = "Julian Todd";
> +  };

This should be it's own commit called `maintainers: add goatchurch` otherwise this looks good to me.
