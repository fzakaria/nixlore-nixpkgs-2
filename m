From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: init at version 1.6.4
Date: Tue, 27 Dec 2022 20:53:18 +0000
Message-ID: <207997.rc1057910835@nixpkgs.nixlore.dev>
In-Reply-To: <207997.patch.36c8e5004689@nixpkgs.nixlore.dev>
References: <207997@nixpkgs.nixlore.dev> <207997.patch.36c8e5004689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207997#discussion_r1057910835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, appimageTools, fetchurl }:
> +
> +let
> +  version = "1.5.12";
> +  pname = "lunatask";
> +  name = "${pname}-${version}";

```suggestion
```
