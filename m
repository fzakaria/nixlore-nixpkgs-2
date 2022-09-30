From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 12:28:23 +0000
Message-ID: <193502.rc984538362@nixpkgs.nixlore.dev>
In-Reply-To: <193502.patch.466b73d659d7@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev> <193502.patch.466b73d659d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#discussion_r984538362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-portabled.nix b/nixos/tests/systemd-portabled.nix
> @@ -0,0 +1,56 @@
> +import ./make-test-python.nix ({pkgs, lib, ...}: let
> +  systemdWithPortabled = pkgs.systemd.override {
> +    withPortabled = true;
> +  };

```suggestion
```
This is not really required since portabled is on by default.
