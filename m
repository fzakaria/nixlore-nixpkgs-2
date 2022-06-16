From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix wrong platform libs when cross-compiling
Date: Thu, 16 Jun 2022 22:28:02 +0000
Message-ID: <177888.rc899575869@nixpkgs.nixlore.dev>
In-Reply-To: <177888.rc899574887@nixpkgs.nixlore.dev>
References: <177888@nixpkgs.nixlore.dev> <177888.rc899574887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177888#discussion_r899575869
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -82,7 +82,7 @@ let
>  
>    passthru = let
>      # When we override the interpreter we also need to override the spliced versions of the interpreter

It is up to date and correct. The difference here is that `passthruFun` can carry derivations in the function closure too that are not filtered out.
