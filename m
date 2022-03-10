From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: add x86_64-darwin/aarch64-darwin support
Date: Thu, 10 Mar 2022 17:34:33 +0000
Message-ID: <163542.rc823979800@nixpkgs.nixlore.dev>
In-Reply-To: <163542.patch.93f7a50d0259@nixpkgs.nixlore.dev>
References: <163542@nixpkgs.nixlore.dev> <163542.patch.93f7a50d0259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163542#discussion_r823979800
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9250,6 +9250,12 @@
> [...]
>      name = "Christoph Neidahl";
>    };
> +  opeik = {
> +    email = "sandro@stikic.com";
> +    github = "opeik";
> +    githubId = 11566773;
> +    name = "Sandro Stikić";
> +  };

Could you split the changes to this file out into a separate commit?
