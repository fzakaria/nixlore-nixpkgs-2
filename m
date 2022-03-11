From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:00:42 +0000
Message-ID: <163582.rc824853155@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824853155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/codesearch/default.nix b/pkgs/tools/text/codesearch/default.nix
> @@ -1,24 +1,23 @@
> [...]
>      description = "Fast, indexed regexp search over large file trees";
>      homepage = "https://github.com/google/codesearch";
> -    license = [ lib.licenses.bsd3 ];
> -    maintainers = [ lib.maintainers.bennofs ];
> -    platforms = lib.platforms.unix;
> +    license = [ licenses.bsd3 ];
> +    maintainers = with maintainers; [ bennofs ];
> +    platforms = platforms.unix;

```suggestion
```
