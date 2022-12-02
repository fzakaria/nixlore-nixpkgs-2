From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Fri, 02 Dec 2022 13:24:39 +0000
Message-ID: <194543.rc1038140301@nixpkgs.nixlore.dev>
In-Reply-To: <194543.rc1035661587@nixpkgs.nixlore.dev>
References: <194543@nixpkgs.nixlore.dev> <194543.rc1035661587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194543#discussion_r1038140301
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -28,14 +28,14 @@
> [...]
>    format = "other";
>  
>    src = fetchFromGitHub {
>      owner = "kovidgoyal";
>      repo = "kitty";
> -    rev = "v${version}";
> -    sha256 = "sha256-IqXRkKzOfqWolH/534nmM2R/69olhFOk6wbbF4ifRd0=";
> +    rev = "refs/tags/v${version}";

https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
