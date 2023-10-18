From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-mclk: init at v0.2.3
Date: Wed, 18 Oct 2023 20:51:06 +0000
Message-ID: <241874.rc1364520994@nixpkgs.nixlore.dev>
In-Reply-To: <241874.patch.45235fe2df8d@nixpkgs.nixlore.dev>
References: <241874@nixpkgs.nixlore.dev> <241874.patch.45235fe2df8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241874#discussion_r1364520994
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/x42-mclk/default.nix b/pkgs/applications/audio/x42-mclk/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:

Personally, I recommend:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, pkg-config
, lv2
}:
```
