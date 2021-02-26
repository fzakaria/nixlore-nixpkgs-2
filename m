From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-credential-gopass: init at 1.12.0
Date: Fri, 26 Feb 2021 14:34:02 +0000
Message-ID: <114457.rc583680425@nixpkgs.nixlore.dev>
In-Reply-To: <114457.patch.864e0e39bb5c@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev> <114457.patch.864e0e39bb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457#discussion_r583680425
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10768,4 +10768,10 @@
> [...]
>      githubId = 31761492;
>    };
> +  benneti = {
> +    name = "Benedikt Tissot";
> +    email = "benedikt.tissot@googlemail.com";
> +    github = "benneti";
> +    githubId = 11725645;
> +  };

if you could do this in a separate commit that would be great. we usually do this because reverts or backports are better that way (and a bit nicer history).
