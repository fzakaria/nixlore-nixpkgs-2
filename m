From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Thu, 29 Jun 2023 07:25:41 +0000
Message-ID: <240329.rc1246226555@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1245171369@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1245171369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1246226555
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, poetry2nix, lib }:
> +poetry2nix.mkPoetryApplication rec {
> +  pname = "animdl";
> +  version = "1.7.17";
> +  src = fetchFromGitHub {
> +    owner = "justfoolingaround";
> +    repo = "animdl";
> +    rev = "fd3277fb919c4b5e7ef42daba0bd001695a9c124";

Please put a comment explaining why you use a commit-SHA directly.

Please also put a link to the issue asking for tags in that comment.
