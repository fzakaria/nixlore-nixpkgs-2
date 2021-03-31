From: "fuwa25519" <fuwa25519@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wownero: 0.8.0.1 -> 0.9.2.2
Date: Wed, 31 Mar 2021 07:46:44 +0000
Message-ID: <117868.rc604669421@nixpkgs.nixlore.dev>
In-Reply-To: <117868.rc602940249@nixpkgs.nixlore.dev>
References: <117868@nixpkgs.nixlore.dev> <117868.rc602940249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117868#discussion_r604669421
X-GitHub-Login: fuwa25519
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

I know exactly what you are getting, I completely agree. That's why randomwow was manually fetched in the first place to make the build precise. Currently this is good enough for me though, do you want to improve the patch or I can drop it, it's not a hard push :D
