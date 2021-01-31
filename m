From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Sun, 31 Jan 2021 17:27:02 +0000
Message-ID: <110832.rc567457351@nixpkgs.nixlore.dev>
In-Reply-To: <110832.rc566485380@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.rc566485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r567457351
X-GitHub-Login: SuperSandro2000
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

> You think we need to specify a hg-git-free mercurial derivation and perform the tests?

If you can easily do it then you can try to achieve it but tests are not a hard requirement.
