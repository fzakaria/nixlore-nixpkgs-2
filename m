From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 28 Jun 2023 21:08:30 +0000
Message-ID: <240329.rc1245772775@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1245172556@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1245172556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1245772775
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, poetry2nix, lib }:
> +poetry2nix.mkPoetryApplication rec {

I have it successfully built and am ready for the next steps. I had to pack 2 of its python dependencies so I have a couple questions:
1. What do I do with those? Do I pack them with this or make a PR for those?
2. One of those does not have a license. What do I do then?
