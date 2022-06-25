From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 14:10:41 +0000
Message-ID: <178526.rc906688698@nixpkgs.nixlore.dev>
In-Reply-To: <178526.patch.2b3a93f65bb3@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.patch.2b3a93f65bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906688698
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14669,4 +14669,10 @@
> [...]
>      githubId = 23001619;
>    };
> +  _0xC45 = {
> +    email = "jason@0xc45.com";
> +    name = "Jason Vigil";
> +    github = "0xC45";
> +    githubId = 56617252;
> +  };

this should be added in a separate commit (`maintainers: add 0xC45`) and added to the top of the file in the properly sorted place
