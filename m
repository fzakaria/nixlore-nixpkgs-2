From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Thu, 07 Sep 2023 05:34:05 +0000
Message-ID: <253605.rc1318102674@nixpkgs.nixlore.dev>
In-Reply-To: <253605.patch.0c8177601d42@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev> <253605.patch.0c8177601d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#discussion_r1318102674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
> @@ -5,19 +5,20 @@
> [...]
> +  version = "2.2.4";
>  
>    src = fetchFromGitHub {
>      owner = "gotify";
>      repo = "server";
>      rev = "v${version}";
> -    sha256 = import ./source-sha.nix;
> +    sha256 = "1kc4l95hrhi7lb9x8gy19xpwj12j4syg6w1kbllf3g3k83sr444f";

```suggestion
    hash = "1kc4l95hrhi7lb9x8gy19xpwj12j4syg6w1kbllf3g3k83sr444f";
```
