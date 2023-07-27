From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-clipboard: 2.1.0 -> 2.2.0
Date: Thu, 27 Jul 2023 00:51:57 +0000
Message-ID: <245631.rc1275617333@nixpkgs.nixlore.dev>
In-Reply-To: <245631.patch.5865a4932fc6@nixpkgs.nixlore.dev>
References: <245631@nixpkgs.nixlore.dev> <245631.patch.5865a4932fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245631#discussion_r1275617333
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "bugaevc";
>      repo = "wl-clipboard";
>      rev = "v${version}";
> -    sha256 = "sha256-lqtLHLsSChWcYWsfFigj0Xveo9doAr7G31fRSaxm0Lw=";
> +    sha256 = "sha256-L4k2jOZ2YtkFpDs2+LAUElYl5aNSC42QxkbMNJ2ZhWQ=";

```suggestion
    hash = "sha256-L4k2jOZ2YtkFpDs2+LAUElYl5aNSC42QxkbMNJ2ZhWQ=";
```
