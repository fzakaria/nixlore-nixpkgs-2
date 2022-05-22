From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Sun, 22 May 2022 13:58:10 +0000
Message-ID: <173430.rc878866216@nixpkgs.nixlore.dev>
In-Reply-To: <173430.patch.b3caa2f1fed4@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev> <173430.patch.b3caa2f1fed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#discussion_r878866216
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engines.nix b/pkgs/games/openra/engines.nix
> @@ -1,4 +1,4 @@
> -{ buildOpenRAEngine, fetchFromGitHub, extraPostFetch }:
> +{ buildOpenRAEngine, fetchFromGitHub, postFetch }:

Is this file ever invoked by users (i.e. outside of nixpkgs)? In that case they won't see a deprecation message this will just be a breaking change.
