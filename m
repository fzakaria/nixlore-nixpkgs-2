From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evsieve: init at 1.3.1
Date: Mon, 07 Aug 2023 20:04:19 +0000
Message-ID: <206339.rc1286337451@nixpkgs.nixlore.dev>
In-Reply-To: <206339.patch.f0fcea2d55c6@nixpkgs.nixlore.dev>
References: <206339@nixpkgs.nixlore.dev> <206339.patch.f0fcea2d55c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206339#discussion_r1286337451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/evsieve/default.nix b/pkgs/tools/inputmethods/evsieve/default.nix
> @@ -0,0 +1,27 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform, ... }:

```suggestion
{ lib
, fetchFromGitHub
, rustPlatform
, libevdev
}:
```
