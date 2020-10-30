From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-categories: fix version
Date: Fri, 30 Oct 2020 16:09:43 +0000
Message-ID: <102161.rc515211671@nixpkgs.nixlore.dev>
In-Reply-To: <102161.rc515180757@nixpkgs.nixlore.dev>
References: <102161@nixpkgs.nixlore.dev> <102161.rc515180757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102161#discussion_r515211671
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "agda-categories";
>  
>    src = fetchFromGitHub {
>      owner = "agda";
>      repo = "agda-categories";
>      rev = "v${version}";
> -    sha256 = "0n6y9xarqhj95i4h56klx10gy0fyckxbfwgiissfknpfq6l0m7r6";
> +    hash = "sha256-Jp8KqMHu2um0jvFxt/pk3gH/QOh0mgJJLElCnFVP3lg=";

`nix-hash --type sha256 --flat --base32 <(echo "sha256-Jp8KqMHu2um0jvFxt/pk3gH/QOh0mgJJLElCnFVP3lg=")` works on nixStable
