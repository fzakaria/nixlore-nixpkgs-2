From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubiomes-viewer: init at 1.12.1
Date: Sun, 16 Jan 2022 15:19:37 +0000
Message-ID: <152918.rc785456241@nixpkgs.nixlore.dev>
In-Reply-To: <152918.rc785448717@nixpkgs.nixlore.dev>
References: <152918@nixpkgs.nixlore.dev> <152918.rc785448717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152918#discussion_r785456241
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cubiomes-viewer/default.nix b/pkgs/applications/misc/cubiomes-viewer/default.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib, stdenv
> +, fetchFromGitHub
> +, qmake, qtbase, wrapQtAppsHook
> +, makeDesktopItem, copyDesktopItems
> +}:

For some reason, I thought of it as the following

```
{
  lib, stdenv # standard stuff
, fetchFromGitHub # fetchers
, qmake, qtbase, wrapQtAppsHook # qt stuff
, makeDesktopItem, copyDesktopItems # other stuff
}:
```

I tried looking at recent PRs for anything which had a similar structure, but found few which had it clustered with multiple in a single line.
