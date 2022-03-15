From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratos: 0.8.0-alpha.3 -> 0.8.3-alpha.1.pre.0
Date: Tue, 15 Mar 2022 13:37:01 +0000
Message-ID: <164268.rc826981089@nixpkgs.nixlore.dev>
In-Reply-To: <164268.rc826978002@nixpkgs.nixlore.dev>
References: <164268@nixpkgs.nixlore.dev> <164268.rc826978002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164268#discussion_r826981089
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -480,6 +480,17 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  - `nixos-generate-config` now puts the dhcp configuration in `hardware-configuration.nix` instead of `configuration.nix`.
> 
> +- ORY Kratos was updated to version 0.8.3-alpha.1.pre.0, which introduces some breaking changes:
> +  - There is now one central brew / bash curl repository:
> +    - `brew install ory/tap/kratos`
> +    - `bash <(curl https://raw.githubusercontent.com/ory/meta/master/install.sh) kratos`
> +  - If you are relying on the SQLite images, update your Docker Pull commands as follows:
> +    - `docker pull oryd/kratos:{version}`

Right, I will drop the brew stuff, but leave the docker pull command update
