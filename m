From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpx-viewer:_0.4.0_=E2=86=92_0.5.0?=
Date: Tue, 03 Oct 2023 17:20:29 +0000
Message-ID: <256727.rc1344468698@nixpkgs.nixlore.dev>
In-Reply-To: <256727.patch.0de039ceeefd@nixpkgs.nixlore.dev>
References: <256727@nixpkgs.nixlore.dev> <256727.patch.0de039ceeefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256727#discussion_r1344468698
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpx-viewer/default.nix b/pkgs/applications/misc/gpx-viewer/default.nix
> @@ -1,31 +1,45 @@
> [...]
> +  ];
> +
> +  hardeningDisable = [ "format" ];
>  
>    meta = with lib; {
>      homepage = "https://blog.sarine.nl/tag/gpxviewer/";
>      description = "Simple tool to visualize tracks and waypoints stored in a gpx file";
> +    changelog = "https://github.com/DaveDavenport/gpx-viewer/blob/${version}/NEWS";

```suggestion
    changelog = "https://github.com/DaveDavenport/gpx-viewer/blob/${src.rev}/NEWS";
```
