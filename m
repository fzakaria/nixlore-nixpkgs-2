From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Tue, 16 Mar 2021 18:08:29 +0000
Message-ID: <116544.rc595422311@nixpkgs.nixlore.dev>
In-Reply-To: <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.patch.c4976f356529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595422311
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "unstable-2021-03-16";
>  
>    src = fetchFromGitHub {
>      owner = "swaywm";
>      repo = "wlroots";
> -    rev = version;
> -    sha256 = "01j38lmgs2c6fq68v8b75pkilia2wsgzgp46ivfbi9hhx47kgcfn";
> +    rev = "c740fcc";

Nitpick (this'll be squashed later) but I'd prefer to use the full SHA-1 hashes / commit IDs here.
