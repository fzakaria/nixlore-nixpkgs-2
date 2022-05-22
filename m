From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Sun, 22 May 2022 14:39:06 +0000
Message-ID: <173430.rc878878783@nixpkgs.nixlore.dev>
In-Reply-To: <173430.rc878866216@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev> <173430.rc878866216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#discussion_r878878783
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engines.nix b/pkgs/games/openra/engines.nix
> @@ -1,4 +1,4 @@
> -{ buildOpenRAEngine, fetchFromGitHub, extraPostFetch }:
> +{ buildOpenRAEngine, fetchFromGitHub, postFetch }:

as far as i can tell no it isn't
