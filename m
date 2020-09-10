From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Thu, 10 Sep 2020 01:57:07 +0000
Message-ID: <97517.rc486016815@nixpkgs.nixlore.dev>
In-Reply-To: <97517.patch.77bd374aaa0e@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev> <97517.patch.77bd374aaa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#discussion_r486016815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
> @@ -1,44 +1,33 @@
> [...]
>  
>    src = python3.pkgs.fetchPypi {
>      inherit pname version;
> -    sha256 = "1830lb95rh1iyi3drlwxzb6y3pqkii0qiyzd40c1kvhvaf1s6lqk";
> +    sha256 = "1ffmbzk4rxnl1yhqfl58v7kvl5m9cbvjm8v7xp4mvr00sgs91lvv";
>    };
>  
> +  patches = [

please add a comment as to why the patch is necesary, and when it's likely to be removed
