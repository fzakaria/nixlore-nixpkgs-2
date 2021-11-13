From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dstp: init at 0.3.0
Date: Sat, 13 Nov 2021 01:28:48 +0000
Message-ID: <145475.rc748663274@nixpkgs.nixlore.dev>
In-Reply-To: <145475.patch.015cc5d95942@nixpkgs.nixlore.dev>
References: <145475@nixpkgs.nixlore.dev> <145475.patch.015cc5d95942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145475#discussion_r748663274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dstp/default.nix b/pkgs/development/tools/dstp/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGo117Module, fetchFromGitHub }:
> +
> +buildGo117Module rec {

```suggestion
buildGoModule rec {
```

Or do we explicitly need 1.17?
