From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Mon, 26 Feb 2024 21:09:00 +0000
Message-ID: <209794.rc1503301251@nixpkgs.nixlore.dev>
In-Reply-To: <209794.rc1501914462@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.rc1501914462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1503301251
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15755,6 +15755,15 @@
> [...]
> +    email = "hi@rin.rocks";
> +    github = "r17x";
> +    githubId = 16365952;
> +    name = "Rin";
> +    keys = [{
> +      fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C";
> +    }];
> +  };

Same PR is fine, but it should be a separate commit called "maintainers: add r17x` since we try to keep a atomic commit history in nixpkgs
