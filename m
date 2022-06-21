From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost: Refactoring and upgrades
Date: Tue, 21 Jun 2022 15:53:10 +0000
Message-ID: <178389.rc902793673@nixpkgs.nixlore.dev>
In-Reply-To: <178389.patch.09724b151700@nixpkgs.nixlore.dev>
References: <178389@nixpkgs.nixlore.dev> <178389.patch.09724b151700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178389#discussion_r902793673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmctl/default.nix b/pkgs/tools/misc/mmctl/default.nix
> @@ -1,24 +1,34 @@
> [...]
> +
>    meta = with lib; {
>      description = "A remote CLI tool for Mattermost";
>      homepage = "https://github.com/mattermost/mmctl";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ ppom ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = platforms.unix;

```suggestion
```
thats the default for buildGoModule
