From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.3.0 -> 0.4.0
Date: Sun, 13 Sep 2020 15:28:41 +0000
Message-ID: <97893.rc487543126@nixpkgs.nixlore.dev>
In-Reply-To: <97893.patch.2f6c1eac7b50@nixpkgs.nixlore.dev>
References: <97893@nixpkgs.nixlore.dev> <97893.patch.2f6c1eac7b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97893#discussion_r487543126
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -1,24 +1,29 @@
> -{ lib, rustPlatform, fetchFromGitHub }:
> +{ lib, rustPlatform, fetchFromGitHub, openssl, pkgconfig }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, openssl }:
```

`pkgconfig` is an alias for `pkg-config`. Also, we generally order `nativeBuildInputs` before `buildInputs`.
