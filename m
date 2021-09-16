From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Thu, 16 Sep 2021 18:45:33 +0000
Message-ID: <137833.rc710383422@nixpkgs.nixlore.dev>
In-Reply-To: <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev> <137833.patch.50e10fe084d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#discussion_r710383422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +let
> +  pname = "viddy";
> +  owner = "sachaos";
> +  version = "0.2.1";
> +in
> +buildGoModule {
> +  inherit pname version;

```suggestion

buildGoModule rec {
  pname = "viddy";
  version = "0.2.1";
```
