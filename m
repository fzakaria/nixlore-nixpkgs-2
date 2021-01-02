From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] probe-run: init at 0.1.8
Date: Sat, 02 Jan 2021 08:59:24 +0000
Message-ID: <97481.rc550860956@nixpkgs.nixlore.dev>
In-Reply-To: <97481.patch.3505c8bcd093@nixpkgs.nixlore.dev>
References: <97481@nixpkgs.nixlore.dev> <97481.patch.3505c8bcd093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97481#discussion_r550860956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/probe-run/default.nix b/pkgs/development/tools/rust/probe-run/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, rustfmt, libusb1 }:

```suggestion
{ stdenv, fetchFromGitHub, rustPlatform, pkg-config, rustfmt, libusb1 }:
```
