From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Thu, 01 Apr 2021 11:13:56 +0000
Message-ID: <117868.rc605572557@nixpkgs.nixlore.dev>
In-Reply-To: <117868.rc602940249@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev> <117868.rc602940249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868#discussion_r605572557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wownero.nix b/pkgs/applications/blockchains/wownero.nix
> @@ -1,40 +1,26 @@
> [...]
>  
>    src = fetchgit {
>      url = "https://git.wownero.com/wownero/wownero.git";
>      rev = "v${version}";
> -    sha256 = "15443xv6q1nw4627ajk6k4ghhahvh82lb4gyb8nvq753p2v838g3";
> -    fetchSubmodules = false;
> +    sha256 = "055hiz8xjkh6v5cx5igwahkzk8cp8z014aw7hl5q8vbpmhv9jfjf";
> +    fetchSubmodules = true;

The download link for a gitea archive is https://git.wownero.com/wownero/RandomWOW/archive/1.1.8.tar.gz which wasn't to hard to figure out.
