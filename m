From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscord-installer: init at 1.0.0-beta
Date: Sun, 04 Apr 2021 17:49:08 +0000
Message-ID: <118471.rc606833064@nixpkgs.nixlore.dev>
In-Reply-To: <118471.r627559900@nixpkgs.nixlore.dev>
References: <118471@nixpkgs.nixlore.dev> <118471.r627559900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118471#discussion_r606833064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordinstaller/default.nix b/pkgs/tools/misc/betterdiscordinstaller/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, lib, fetchurl }:
> +let
> +  pname = "betterdiscordinstaller";
> +  version = "1.0.0-beta";
> +  name = "BetterDiscord-Linux";

```suggestion
  pname = "betterdiscordinstaller";
  version = "1.0.0-beta";
  name = "${pname}-${version}";
```
