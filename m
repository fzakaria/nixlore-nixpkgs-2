From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Wed, 17 Nov 2021 22:55:29 +0000
Message-ID: <145166.rc751708174@nixpkgs.nixlore.dev>
In-Reply-To: <145166.rc751643471@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.rc751643471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r751708174
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,39 @@
> [...]
> +buildGoModule {
> +  inherit pname version ;
>  
>    src = fetchFromGitHub {
>      owner = "kumahq";
>      repo = "kuma";
>      rev = version;
> +    leaveDotGit = true;

Many thankś for this, i forgot this in code, i used it to test get version from git, but after some time, i check other packages and see many using same major version in another fields like buildDate and ### gitLastCommit field
