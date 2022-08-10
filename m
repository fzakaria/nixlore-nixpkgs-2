From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Wed, 10 Aug 2022 03:40:29 +0000
Message-ID: <183763.rc941986706@nixpkgs.nixlore.dev>
In-Reply-To: <183763.rc940931508@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev> <183763.rc940931508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#discussion_r941986706
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -1,16 +1,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "JetBrains";
>      repo = "JetBrainsRuntime";
>      rev = "jb${version}";
> -    sha256 = "sha256-TPNYZUkAoiZfp7Ci3fslKnRNGY1lnyIhXYUt6J31lwI=";
> +    hash = "sha256-WKgNo4eFOCl0tN6LhBsgxzbD355Wc50WBk1mXwmEuag=";
>    };

Opened an issue upstream, going to go with the `hash = if macos then X else Y` approach.
