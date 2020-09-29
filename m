From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Tue, 29 Sep 2020 20:19:06 +0000
Message-ID: <98381.rc497019106@nixpkgs.nixlore.dev>
In-Reply-To: <98381.rc494212517@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev> <98381.rc494212517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#discussion_r497019106
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -1,41 +1,75 @@
> [...]
> +  # which contains the latest stable parts definitions
> +  partsSha = "e79a69765026f3fda8aab1b3e7a4952c28047a62";
> +in
> +
>  mkDerivation rec {
>    pname = "fritzing";
> -  version = "0.9.3b";
> +  version = "0.9.4";

OK, I changed the version to include the build number. I can squash the commits if wanted, or someone squashes when merging...
