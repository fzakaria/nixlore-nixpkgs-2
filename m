From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Tue, 06 Jul 2021 04:34:22 +0000
Message-ID: <129179.rc664228529@nixpkgs.nixlore.dev>
In-Reply-To: <129179.rc663414188@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev> <129179.rc663414188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#discussion_r664228529
X-GitHub-Login: jonringer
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

I may need to clarify this for packages exposed in all-packages.nix or packages that people would directly consume (e.g. tensorflow)

The desire of the that clause is for people upgrading to be able to anticipate a breakage. I don't think many will care if a package within an ecosystem gets bumped.
