From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screentest: init at unstable-2021-05-10
Date: Fri, 28 Jul 2023 18:19:50 +0000
Message-ID: <244757.rc1277940960@nixpkgs.nixlore.dev>
In-Reply-To: <244757.r1552694441@nixpkgs.nixlore.dev>
References: <244757@nixpkgs.nixlore.dev> <244757.r1552694441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244757#discussion_r1277940960
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/screentest/default.nix b/pkgs/applications/graphics/screentest/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-TJ47c77vQ/aRBJ2uEiFLuAR4dd4CMEo+iAAx0HCFbmA=";
> +  };
> +
> +  preConfigure = "./autogen.sh";
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake

```suggestion
    autoreconfHook
```
