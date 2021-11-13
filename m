From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.llfuse: fix cross
Date: Sat, 13 Nov 2021 11:41:52 +0000
Message-ID: <145655.rc748714918@nixpkgs.nixlore.dev>
In-Reply-To: <145655.rc748651965@nixpkgs.nixlore.dev>
References: <145655@nixpkgs.nixlore.dev> <145655.rc748651965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145655#discussion_r748714918
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -31,8 +31,13 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ contextlib2 ];
>  
> +  preConfigure = ''

I feel the same here as in https://github.com/NixOS/nixpkgs/pull/145072#discussion_r746097535.  What do you think?
