From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webwormhole: init at git-2021-01-16
Date: Thu, 25 Feb 2021 11:13:26 +0000
Message-ID: <114269.rc582748389@nixpkgs.nixlore.dev>
In-Reply-To: <114269.patch.70e969bf8c98@nixpkgs.nixlore.dev>
References: <114269@nixpkgs.nixlore.dev> <114269.patch.70e969bf8c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114269#discussion_r582748389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/webwormhole/default.nix b/pkgs/tools/networking/webwormhole/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "webwormhole";
> +  version = "git-2021-01-16";

```suggestion
  version = "unstable-2021-01-16";
```
