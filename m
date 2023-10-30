From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Mon, 30 Oct 2023 09:59:51 +0000
Message-ID: <258995.rc1375951272@nixpkgs.nixlore.dev>
In-Reply-To: <258995@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1375951272
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/oreo-cursors-plus/default.nix b/pkgs/data/icons/oreo-cursors-plus/default.nix
> @@ -0,0 +1,66 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  pkgs,
> +  cursorsConf ? null, # If set to a string, overwrites contents of './cursors.conf' with it
> +  ...

```suggestion
```
