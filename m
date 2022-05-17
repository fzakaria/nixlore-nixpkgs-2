From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: made derivation compile when overriding to certain older versions
Date: Tue, 17 May 2022 19:46:11 +0000
Message-ID: <152988.rc875203234@nixpkgs.nixlore.dev>
In-Reply-To: <152988.patch.6a9e61bde1a0@nixpkgs.nixlore.dev>
References: <152988@nixpkgs.nixlore.dev> <152988.patch.6a9e61bde1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152988#discussion_r875203234
X-GitHub-Login: Artturin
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

split this in to a separate commit before the main commit called `maintainers: add dukc`
