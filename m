From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 17:51:30 +0000
Message-ID: <131970.rc684807985@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc684795513@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc684795513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684807985
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fastnlo_toolkit";
> -  version = "2.3.1pre-2411";
> +  rev = "2823";

So we're just dumping every variable into the sandbox from now on?

The things you write are supposed to be meaningful, not necessarily as short or convenient as can be. If other packages fail to do so, that is also a problem, not an excuse.

Another non-goal is minimizing repetition in string literals, specifically because it's not meaningful when the pattern is incidental, so I agree with you @veprbl regarding the other comment.
