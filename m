From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.11] aws-workspaces: 4.1.0 -> 4.5.0
Date: Thu, 13 Apr 2023 21:04:57 +0000
Message-ID: <225163.rc1166024459@nixpkgs.nixlore.dev>
In-Reply-To: <225163.rc1161155853@nixpkgs.nixlore.dev>
References: <225163@nixpkgs.nixlore.dev> <225163.rc1161155853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225163#discussion_r1166024459
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3822,6 +3822,18 @@
> [...]
> +    email = "hi@d-xo.org";
> +    github = "d-xo";
> +    githubId = 6689924;
> +    name = "David Terry";
> +  };
> +  dylanmtaylor = {
> +    email = "dylan@dylanmtaylor.com";
> +    github = "dylamtaylor";

cherry-picked the fix in https://github.com/NixOS/nixpkgs/pull/225163/commits/8add8664729470f2472ee91e26919f17935b327d
