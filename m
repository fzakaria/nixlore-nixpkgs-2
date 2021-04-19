From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock-effects: 1.6-2 -> 1.6-3
Date: Mon, 19 Apr 2021 16:25:21 +0000
Message-ID: <119869.rc615997135@nixpkgs.nixlore.dev>
In-Reply-To: <119869.patch.e218eaee93d9@nixpkgs.nixlore.dev>
References: <119869@nixpkgs.nixlore.dev> <119869.patch.e218eaee93d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119869#discussion_r615997135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -1,18 +1,27 @@
> [...]
>    pname = "swaylock-effects";
> -  version = "v1.6-2";
> +  version = "v1.6-3";
>  
>    src = fetchFromGitHub {
>      owner = "mortie";
>      repo = "swaylock-effects";
>      rev = version;

```suggestion
    rev = "v${version}";
```
