From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Mon, 18 Jan 2021 00:37:05 +0000
Message-ID: <94097.rc559264936@nixpkgs.nixlore.dev>
In-Reply-To: <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev> <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#discussion_r559264936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitLab, pkg-config, libyamlcpp, libevdev }:

```suggestion
{ stdenv, lib, fetchFromGitLab, pkg-config, libyamlcpp, libevdev }:
```
