From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: create sage team
Date: Wed, 18 Nov 2020 20:26:10 +0000
Message-ID: <104083.rc526398415@nixpkgs.nixlore.dev>
In-Reply-To: <104083.rc525659865@nixpkgs.nixlore.dev>
References: <104083@nixpkgs.nixlore.dev> <104083.rc525659865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104083#discussion_r526398415
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
>      inherit version;
>      description = "C++ library for exact, high-performance linear algebra";
>      license = stdenv.lib.licenses.lgpl21Plus;
> -    maintainers = [stdenv.lib.maintainers.timokau];
> +    maintainers = with stdenv.lib.maintainers; teams.sage.members;

As I wrote in the other thread, I was confused myself and thought it was `lib.maintainers.teams`. Then the `with maintainers` would have made it easier to add further maintainers. Changed now.
