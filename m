From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchbay: init at 8.1.0
Date: Fri, 11 Mar 2022 22:50:01 +0000
Message-ID: <163692.rc825175817@nixpkgs.nixlore.dev>
In-Reply-To: <163692.patch.b420440aa930@nixpkgs.nixlore.dev>
References: <163692@nixpkgs.nixlore.dev> <163692.patch.b420440aa930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163692#discussion_r825175817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb-patchbay/default.nix b/pkgs/applications/networking/ssb-patchbay/default.nix
> @@ -0,0 +1,54 @@
> +{ appimageTools, symlinkJoin, lib, fetchurl, makeDesktopItem, gsettings-desktop-schemas, gtk3 }:
> +
> +let
> +  pname = "ssb-patchbay";
> +  version = "8.1.0";
> +  name = "patchbay-${version}";

```suggestion
```
All appimageTools.* things now understand pname. Also name should always match `pname+"-"+version`.
