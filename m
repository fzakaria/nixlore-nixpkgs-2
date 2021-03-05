From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 16:23:56 +0000
Message-ID: <115197.rc588439167@nixpkgs.nixlore.dev>
In-Reply-To: <115197.patch.8cac1707f216@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.patch.8cac1707f216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588439167
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bootil/default.nix b/pkgs/development/libraries/bootil/default.nix
> @@ -1,18 +1,8 @@
> [...]
> -    # License unsure - see https://github.com/garrynewman/bootil/issues/21
> -    license = lib.licenses.free;
> -    maintainers = [ lib.maintainers.abigailbuccaneer ];
> -    platforms = lib.platforms.all;
> -    # Build uses `-msse` and `-mfpmath=sse`
> -    badPlatforms = [ "aarch64-linux" ];
> -  };
> +  name = "bootil";

```suggestion
  pname = "bootil";
```
