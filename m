From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcrcon: 0.7.1 -> 0.7.2
Date: Fri, 05 Nov 2021 01:19:58 +0000
Message-ID: <144458.rc743330275@nixpkgs.nixlore.dev>
In-Reply-To: <144458.patch.7d52a5d4fd7b@nixpkgs.nixlore.dev>
References: <144458@nixpkgs.nixlore.dev> <144458.patch.7d52a5d4fd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144458#discussion_r743330275
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mcrcon/default.nix b/pkgs/tools/networking/mcrcon/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.7.2";
>  
>    src = fetchFromGitHub {
>      owner = "Tiiffi";
>      repo = "mcrcon";
>      rev = "v${version}";
> -    sha256 = "004h1glagyw1mic1k461bky0w2fxdfhrhcqjzr9wp6gvyy9s8bix";
> +    sha256 = "sha256-cedeKsZgEyu0jqN4kBSgMJzFNUfCVXCEwH3M54miSG4=";

`sha256` could be updated to `hash`
