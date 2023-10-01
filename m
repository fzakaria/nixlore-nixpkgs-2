From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchmate: 0.4.4 -> 0.4.5
Date: Sun, 01 Oct 2023 06:23:31 +0000
Message-ID: <255011.rc1342083611@nixpkgs.nixlore.dev>
In-Reply-To: <255011.patch.3c89358266d4@nixpkgs.nixlore.dev>
References: <255011@nixpkgs.nixlore.dev> <255011.patch.3c89358266d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255011#discussion_r1342083611
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watchmate/default.nix b/pkgs/applications/misc/watchmate/default.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "0.4.5";
>  
>    src = fetchFromGitHub {
>      owner = "azymohliad";
>      repo = "watchmate";
> -    rev = "v${version}";
> -    hash = "sha256-+E1tyDfFSu3J89fXd75bdYxh+Z1zTwKL6AmMTNQBEYY=";
> +    rev = "v0.4.5";

```suggestion
    rev = "v${version}";
```
