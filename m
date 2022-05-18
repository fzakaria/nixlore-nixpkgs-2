From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Wed, 18 May 2022 20:40:23 +0000
Message-ID: <152988.rc876352238@nixpkgs.nixlore.dev>
In-Reply-To: <152988.rc875203234@nixpkgs.nixlore.dev>
References: <152988@nixpkgs.nixlore.dev> <152988.rc875203234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988#discussion_r876352238
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3168,6 +3168,12 @@
> [...]
>      }];
>    };
> +  dukc = {
> +    email = "ajieskola@gmail.com";
> +    github = "dukc";
> +    githubId = 24233408;
> +    name = "Ate Eskola";
> +  };

I split into separate commit, but it ended up after, not before, the main commit. I tried to swap their order once, screwed up somehow and had to do the split again.
