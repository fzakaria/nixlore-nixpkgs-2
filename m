From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] lossless-cut: Init at version 3.23.7
Date: Tue, 14 Jul 2020 20:40:37 +0000
Message-ID: <91683.rc454631326@nixpkgs.nixlore.dev>
In-Reply-To: <91683.rc446593371@nixpkgs.nixlore.dev>
References: <91683@nixpkgs.nixlore.dev> <91683.rc446593371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683#discussion_r454631326
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut/default.nix b/pkgs/applications/video/lossless-cut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "14vfmidj0m11vd1asghmcxwj102c468n6wb4swagnjzrxqh22xa3";
> +  };
> +
> +  yarnNix = ./yarn.nix;
> +  yarnLock = "${src}/yarn.lock";
> +  packageJSON = "${src}/package.json";

I didn't mean to say that the default settings will work for nixpkgs. You might need to copy file to nixpkgs repo at least for `packageJSON` to avoid IFD.
