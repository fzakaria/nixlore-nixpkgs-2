From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsctl: fix tests for linux
Date: Tue, 12 Apr 2022 14:11:37 +0000
Message-ID: <167411.rc848486443@nixpkgs.nixlore.dev>
In-Reply-To: <167411.rc848349753@nixpkgs.nixlore.dev>
References: <167411@nixpkgs.nixlore.dev> <167411.rc848349753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167411#discussion_r848486443
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -11,13 +11,19 @@ buildGoModule rec {
>      sha256 = "sha256-uCNWgaLZMm1vPxFduj8mpjKYuYlp1ChF6bK+bmAWy50=";
>    };
>  
> +  postPatch = ''

Done
