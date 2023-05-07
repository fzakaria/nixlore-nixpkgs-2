From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Sun, 07 May 2023 19:03:26 +0000
Message-ID: <230301.rc1186899733@nixpkgs.nixlore.dev>
In-Reply-To: <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.patch.41879a9237b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1186899733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -4,10 +4,18 @@
> [...]
> +, iina
> +, catt
> +, syncplay
> +, ffmpeg
>  , aria2
> +, player ? "mpv"
> +, chromecastSupport ? false
> +, sync ? false

```suggestion
, syncSupport ? false
```
