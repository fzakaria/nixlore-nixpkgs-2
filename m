From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Thu, 15 Dec 2022 01:01:53 +0000
Message-ID: <178258.rc1049114890@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1049114890
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,123 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, cpm

```suggestion
, cpm-cmake
```
