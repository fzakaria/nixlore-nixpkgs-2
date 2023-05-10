From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.5 -> 0.7
Date: Wed, 10 May 2023 06:03:53 +0000
Message-ID: <230885.rc1189395499@nixpkgs.nixlore.dev>
In-Reply-To: <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
References: <230885@nixpkgs.nixlore.dev> <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230885#discussion_r1189395499
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -1,31 +1,54 @@
> [...]
> -  version = "0.5";
> +  version = "0.7";
>  
>    src = fetchgit {
> -    url = "https://git-tails.immerda.ch/onioncircuits/";
> +    url = "https://gitlab.tails.boum.org/tails/onioncircuits";
>      rev = version;
>      sha256 = "13mqif9b9iajpkrl9ijspdnvy82kxhprxd5mw3njk68rcn4z2pcm";

Don't forget to change the hash.
