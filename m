From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperion-ng: init at 2.0.12
Date: Sat, 16 Apr 2022 11:53:53 +0000
Message-ID: <168897.rc851620028@nixpkgs.nixlore.dev>
In-Reply-To: <168897.patch.78edb6866954@nixpkgs.nixlore.dev>
References: <168897@nixpkgs.nixlore.dev> <168897.patch.78edb6866954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168897#discussion_r851620028
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -519,6 +519,12 @@
> [...]
>      name = "Alex Eyre";
>    };
> +  algram = {
> +    email = "aliasgram@gmail.com";
> +    github = "Algram";
> +    githubId = 5053729;
> +    name = "Alias Gram";
> +  };

Please put this in a separate commit, so there are exactly 2 commits in this PR.

The commit message should be:
- `maintainers: add algram` - for the `maintainers/maintainer-list.nix` changes
- `hyperion-ng: init at 2.0.12` - for other changes
