From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 21:45:26 +0000
Message-ID: <201859.rc1064050442@nixpkgs.nixlore.dev>
In-Reply-To: <201859.rc1064046970@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev> <201859.rc1064046970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1064050442
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -61,17 +60,6 @@ let
>        print "success\n" if true;
>      '';
>  
> -    pypy2 = writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''

Dropped that commit, misunderstood the python2/pypy2 relationship.
