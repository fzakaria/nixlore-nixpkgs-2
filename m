From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk8: 8u272-b10 -> 8u322-ga
Date: Wed, 09 Mar 2022 14:39:49 +0000
Message-ID: <162902.rc822717467@nixpkgs.nixlore.dev>
In-Reply-To: <162902.patch.46ba52d71272@nixpkgs.nixlore.dev>
References: <162902@nixpkgs.nixlore.dev> <162902.patch.46ba52d71272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162902#discussion_r822717467
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -19,68 +19,20 @@ let
> [...]
> -
> +    src = fetchFromGitHub {
> +      owner = "openjdk";
> +      repo = "jdk8u";
> +      rev = "jdk${version}";
> +      sha256 = "sha256-e39Yv+NDQG7z6fGmpKEnkKd5MoHZ50SXlq/Q7lzWcDA=";
> +    };
> +

```suggestion

```
