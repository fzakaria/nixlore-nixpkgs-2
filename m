From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: Fix crashes due to newer OpenSSL
Date: Fri, 03 Jun 2022 09:42:48 +0000
Message-ID: <176071.rc888793085@nixpkgs.nixlore.dev>
In-Reply-To: <176071.rc888785649@nixpkgs.nixlore.dev>
References: <176071@nixpkgs.nixlore.dev> <176071.rc888785649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176071#discussion_r888793085
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -10,6 +10,17 @@ stdenv.mkDerivation rec {
>       sha256 = "sha256-U5i5IAyJF4359q6M6mQemEuG7+inPYIXqLy8GHv4dkg=";
>    };
>  
> +  patches = [

Isn't it obvious that the commit is cherry-picked from `master` and must thus appear in the next release?

Your issue might get us the next release a little sooner, but I fail to see the value it provides as link/comment in nixpkgs.
