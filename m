From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Sat, 03 Jul 2021 22:03:38 +0000
Message-ID: <129179.rc663414188@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#discussion_r663414188
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -111,6 +111,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>    * The data directory remains located at `/var/lib/bitwarden_rs`, for backwards compatibility.
>  
> +* Python package `pytest-rerunfailures` was upgraded to a new major release. See [upstream changelog](https://github.com/pytest-dev/pytest-rerunfailures/blob/10.1/CHANGES.rst#101-2021-07-02).
> +

I've interpreted https://github.com/NixOS/nixpkgs/blob/c95467f1bf721f15a459286fda454f6f946bc5bc/.github/PULL_REQUEST_TEMPLATE.md#L26-L27 (introduced by PR #125421) to apply to major version bumps of any package, i.e. including this one here. Dunno if that's a good idea though, as it would make the NixOS release notes quite long and verbose.
