From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlaplus: 1.7.0 -> 1.7.1 base upon released jar file
Date: Sat, 20 Nov 2021 18:25:40 +0000
Message-ID: <146648.rc753700729@nixpkgs.nixlore.dev>
In-Reply-To: <146648.patch.3024611e45c9@nixpkgs.nixlore.dev>
References: <146648@nixpkgs.nixlore.dev> <146648.patch.3024611e45c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146648#discussion_r753700729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3908,6 +3908,12 @@
>      githubId = 183879;
>      name = "Florian Klink";
>    };
> +  florentc = {

Please cherry-pick the commit into the PR where you are adding yourself as a maintainer to a package. This makes sure all maintainers entries are actually used and we do not collect stale ones.
