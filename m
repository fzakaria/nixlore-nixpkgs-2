From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ftxui: 3.0.0 -> 4.1.0
Date: Sun, 21 May 2023 23:06:27 +0000
Message-ID: <232288.rc1199841910@nixpkgs.nixlore.dev>
In-Reply-To: <232288.patch.40bb45b83f32@nixpkgs.nixlore.dev>
References: <232288@nixpkgs.nixlore.dev> <232288.patch.40bb45b83f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232288#discussion_r1199841910
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ftxui/default.nix b/pkgs/development/libraries/ftxui/default.nix
> @@ -1,51 +1,45 @@
> [...]
> +    gbenchmark
>      graphviz
> +    gtest
>    ];
>  
>    cmakeFlags = [
>      "-DFTXUI_BUILD_EXAMPLES=OFF"
> +    "-DFTXUI_BUILD_TESTS=On"

nitpick
```suggestion
    "-DFTXUI_BUILD_TESTS=ON"
```
