From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:00:50 +0000
Message-ID: <163582.rc824853282@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.e822bf4e6b67@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.e822bf4e6b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824853282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ua/default.nix b/pkgs/tools/networking/ua/default.nix
> @@ -1,31 +1,31 @@
> [...]
> +  meta = with lib; {
>      homepage = "https://github.com/sloonz/ua";
> -    license = lib.licenses.isc;
> +    license = licenses.isc;
>      description = "Universal Aggregator";
> -    platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ ttuegel ];
> +    platforms = platforms.unix;

```suggestion
```
