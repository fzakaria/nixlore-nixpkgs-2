From: "portothree" <portothree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llama: init at 1.0.1
Date: Wed, 15 Dec 2021 13:33:09 +0000
Message-ID: <150472.rc769628646@nixpkgs.nixlore.dev>
In-Reply-To: <150472.rc769621003@nixpkgs.nixlore.dev>
References: <150472@nixpkgs.nixlore.dev> <150472.rc769621003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150472#discussion_r769628646
X-GitHub-Login: portothree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13402,4 +13402,16 @@
> [...]
> +    githubId = 3718120;
> +  };
> +  antonmedv = {
> +    name = "Anton Medvedev";
> +    email = "anton+github@medv.io";
> +    github = "antonmedv";
> +    githubId = 141232;
> +  };

The contributing doc wasn't very clear if maintainers should be project owner/maintainer or just someone to maintain the nix module, so I have added both. 
It's means that I have to open a different PR to include maintainers or just pick the commit outside of `llama: init at 1.0.1`?
