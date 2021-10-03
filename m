From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evscript: git-47f86f0 -> unstable-2021-06-16
Date: Sun, 03 Oct 2021 02:35:00 +0000
Message-ID: <127621.rc720757417@nixpkgs.nixlore.dev>
In-Reply-To: <127621.patch.4f57b0f3e336@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev> <127621.patch.4f57b0f3e336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621#discussion_r720757417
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

It is not allowed to directly fetch commits from a fork. Please fetch from the main repo and add your changes as patch(es).
