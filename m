From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talosctl: 0.14.1 -> 0.14.2, install completion
Date: Sun, 13 Feb 2022 18:46:13 +0000
Message-ID: <159043.rc805399297@nixpkgs.nixlore.dev>
In-Reply-To: <159043.rc805337372@nixpkgs.nixlore.dev>
References: <159043@nixpkgs.nixlore.dev> <159043.rc805337372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159043#discussion_r805399297
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
> @@ -1,18 +1,23 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-JeZ+Q6LTDJtoxfu4mJNc3wv3Y6OPcIUvgnozj9mWwLw=";
> +    inherit sha256;
>    };
>  
> -  vendorSha256 = "sha256-ujbEWvcNJJOUegVgAGEPwYF02TiqD1lZELvqc/Gmb4A=";
> -
>    # look for GO_LDFLAGS getting set in the Makefile

Done.
