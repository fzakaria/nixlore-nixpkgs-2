From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpaperd: init at 0.2.0
Date: Fri, 09 Dec 2022 15:38:57 +0000
Message-ID: <205315.rc1044576737@nixpkgs.nixlore.dev>
In-Reply-To: <205315.patch.423f76188910@nixpkgs.nixlore.dev>
References: <205315@nixpkgs.nixlore.dev> <205315.patch.423f76188910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205315#discussion_r1044576737
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3704,6 +3704,12 @@
> [...]
>      }];
>    };
> +  DPDmancul = {
> +    name = "Davide Peressoni";
> +    email = "davide.peressoni@tuta.io";
> +    matrix = "@dpd-:matrix.org";
> +    githubId = 3186857;
> +  };

Welcome to nixpkgs! This should be done in a seperate commit like `maintainers: add DPDmancul`.
