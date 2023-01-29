From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sn0int: 0.24.3 -> 0.25.0
Date: Sun, 29 Jan 2023 09:29:34 +0000
Message-ID: <213255.rc1089910737@nixpkgs.nixlore.dev>
In-Reply-To: <213255.rc1089836884@nixpkgs.nixlore.dev>
References: <213255@nixpkgs.nixlore.dev> <213255.rc1089836884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213255#discussion_r1089910737
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sn0int/default.nix b/pkgs/tools/security/sn0int/default.nix
> @@ -9,16 +9,16 @@
> [...]
> +  version = "0.25.0";
>  
>    src = fetchFromGitHub {
>      owner = "kpcyrd";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-KREYWM5WOdPzLbOlrATiCCfFwE951KEo03yWNfyG8Bw=";
> +    rev = "refs/tags/v${version}";

Because we want to prevent branch/tag confusion.
