From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 11 May 2021 18:41:33 +0000
Message-ID: <122608.rc630433101@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r630433101
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/default.nix b/pkgs/build-support/flatten-references-graph/default.nix
> @@ -0,0 +1,29 @@
> +{
> +  bash,
> +  nix-gitignore,
> +  python39Packages,

Do you have to pick Python 3.9 or would our currenty default Python3 also work here?
