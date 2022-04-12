From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsctl: fix tests for linux
Date: Tue, 12 Apr 2022 11:56:57 +0000
Message-ID: <167411.rc848349753@nixpkgs.nixlore.dev>
In-Reply-To: <167411.patch.239b635ac2d4@nixpkgs.nixlore.dev>
References: <167411@nixpkgs.nixlore.dev> <167411.patch.239b635ac2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167411#discussion_r848349753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -11,13 +11,19 @@ buildGoModule rec {
>      sha256 = "sha256-uCNWgaLZMm1vPxFduj8mpjKYuYlp1ChF6bK+bmAWy50=";
>    };
>  
> +  postPatch = ''

It would be nice to add some comments to know why those tests failed.
