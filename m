From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Sun, 31 Jan 2021 18:21:42 +0000
Message-ID: <110832.rc567464105@nixpkgs.nixlore.dev>
In-Reply-To: <110832.rc566485380@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.rc566485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r567464105
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
> @@ -3,34 +3,28 @@
> [...]
> -  # Needs patch to work with Mercurial 4.8
> -  # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg
> -  patches =
> -    fetchpatch {
> -      url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";
> -      sha256 = "12r4qzbc5xcqwv0kvf8g4wjji7n45421zkbf6i75vyi4nl6n4j15";
> -    };
> +  doCheck = false;

If it isn't I would maybe prefer to defer it to another PR and get that change "in" for now.
