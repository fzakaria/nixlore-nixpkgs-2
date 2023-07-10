From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 5.0.4 -> 5.0.6
Date: Mon, 10 Jul 2023 17:13:36 +0000
Message-ID: <242629.rc1258615003@nixpkgs.nixlore.dev>
In-Reply-To: <242629.patch.ca90d55f0f03@nixpkgs.nixlore.dev>
References: <242629@nixpkgs.nixlore.dev> <242629.patch.ca90d55f0f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242629#discussion_r1258615003
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -52,7 +52,7 @@ in
>  
>      src = fetchzip {
>        url = "https://github.com/koekeishiya/yabai/releases/download/v${version}/yabai-v${version}.tar.gz";
> -      sha256 = "sha256-2PH3Hi9x0323MjKHPybNmFddvNNlsaDb1LdiVcZTNJc=";
> +      sha256 = "sha256-1szyjcwkhn2wbrcfhh9lh5bnfm1cavxrx6xj4q7521z3zj29a9kf";

the stuff behind sha256- isn't a SRI hash

```
❯ nix build ".#yabai"
error: invalid SRI hash '1szyjcwkhn2wbrcfhh9lh5bnfm1cavxrx6xj4q7521z3zj29a9kf'
(use '--show-trace' to show detailed location information)
```
