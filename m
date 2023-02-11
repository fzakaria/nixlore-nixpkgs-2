From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Sat, 11 Feb 2023 17:22:18 +0000
Message-ID: <215614.rc1103667360@nixpkgs.nixlore.dev>
In-Reply-To: <215614.patch.fd18361c85b1@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev> <215614.patch.fd18361c85b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#discussion_r1103667360
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12821,6 +12821,11 @@
>      githubId = 12877905;
>      name = "Roman Volosatovs";
>    };
> +  rxiao = {
> +    email = "ben.xiao@me.com";
> +    github = "benxiao";
> +    githubId = 10908495;
> +  };

Currently a `name` attribute is required, and this is causing `ofborg` eval to fail.
