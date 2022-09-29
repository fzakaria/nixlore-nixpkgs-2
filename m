From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-02-02 -> nightly-2022-09-26
Date: Thu, 29 Sep 2022 02:27:14 +0000
Message-ID: <192999.rc983007378@nixpkgs.nixlore.dev>
In-Reply-To: <192999.rc982818119@nixpkgs.nixlore.dev>
References: <192999@nixpkgs.nixlore.dev> <192999.rc982818119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192999#discussion_r983007378
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/default.nix b/pkgs/applications/emulators/ruffle/default.nix
> @@ -9,27 +9,39 @@
> [...]
> +  version = "nightly-2022-09-26";
>  
>    src = fetchFromGitHub {
>      owner = "ruffle-rs";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-AV3zGfWacYdkyxHED1nGwTqRHhXpybaCVnudmHqWvqw=";
> +    sha256 = "o0geKXODFRPKN4JgW+Sg16uPhBS5rrlMCmFSc9AcNPQ=";

I went half-way and re-added the prefix. I did not make any intentional changes, I just ran `nix-prefetch-github` with the `--nix` option, and that's what it output. If it matters significantly, it might be a good idea to have this changed in that tool, since I am sure I am not the only person using it to contribute to nixpkgs.
