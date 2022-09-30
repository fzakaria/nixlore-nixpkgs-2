From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 13:02:28 +0000
Message-ID: <193502.rc984569176@nixpkgs.nixlore.dev>
In-Reply-To: <193502.rc984538362@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev> <193502.rc984538362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#discussion_r984569176
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-portabled.nix b/nixos/tests/systemd-portabled.nix
> @@ -0,0 +1,56 @@
> +import ./make-test-python.nix ({pkgs, lib, ...}: let
> +  systemdWithPortabled = pkgs.systemd.override {
> +    withPortabled = true;
> +  };

Ah yes, well it wasn't at the start of this PR.  Didn't remove it when I set the default to true, because I wanted to find out how ofborg reacts to a change needing sooo many rebuilds :)
