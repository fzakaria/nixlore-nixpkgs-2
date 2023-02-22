From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 2.20.0 -> 3.1.0
Date: Wed, 22 Feb 2023 22:04:10 +0000
Message-ID: <215429.rc1115013496@nixpkgs.nixlore.dev>
In-Reply-To: <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
References: <215429@nixpkgs.nixlore.dev> <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215429#discussion_r1115013496
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -11,18 +11,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pre-commit";
>      repo = "pre-commit";
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-+JrnJz+wFbzVw9ysPX85DDE6suF3VU7gQZdp66x5TKY=";
> +    rev = "v${version}";
> +    hash = "sha256-+JrnJz+wFbzVw9ysPX85DDE6suF3VU7gQZdp66x5TKY=";

I just ran `pre-commit --version` and it still said “2.20.0”. I think that this hash needs to be changed in order for a new source tarball to be used.
