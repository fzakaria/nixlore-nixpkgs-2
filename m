From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: add desktop file
Date: Fri, 21 Oct 2022 00:07:59 +0000
Message-ID: <196986.rc1001232921@nixpkgs.nixlore.dev>
In-Reply-To: <196986.patch.0763b2b95707@nixpkgs.nixlore.dev>
References: <196986@nixpkgs.nixlore.dev> <196986.patch.0763b2b95707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196986#discussion_r1001232921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/galaxy-buds-client/default.nix b/pkgs/applications/audio/galaxy-buds-client/default.nix
> @@ -6,9 +6,14 @@
> [...]
> +, copyDesktopItems
> +, graphicsmagick
>  }:
>  
> -buildDotnetModule rec {
> +let exeName = "GalaxyBudsClient";
> +
> +in buildDotnetModule rec {

```suggestion
buildDotnetModule rec {
```
