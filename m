From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evscript: git-47f86f0 -> unstable-2021-06-16
Date: Mon, 11 Oct 2021 13:18:45 +0000
Message-ID: <127621.rc726110654@nixpkgs.nixlore.dev>
In-Reply-To: <127621.rc720757417@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev> <127621.rc720757417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621#discussion_r726110654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +  version = "unstable-2021-06-16";
>  
>    src = fetchFromGitHub {
>      owner = "myfreeweb";
>      repo = pname;
> -    rev = "47f86f0d15add2af785ea1ff47f24d130026d1b4";
> -    sha256 = "1xm8297k0d8d0aq7fxgmibr4qva4d02cb6gnnlzq77jcmnknxv14";
> +    rev = "410603abf4810320bf79bde90cc85367b71a8b12";

When I visit https://github.com/unrelentingtech/evscript/commit/410603abf4810320bf79bde90cc85367b71a8b12 I get a yellow warning showing ``This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.`` which means we can't fetch it. Either switch to your fork or add your changes as a patch.
