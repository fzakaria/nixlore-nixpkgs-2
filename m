From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: fix build on darwin
Date: Tue, 16 Mar 2021 22:52:11 +0000
Message-ID: <116537.rc595594201@nixpkgs.nixlore.dev>
In-Reply-To: <116537.patch.18ff588551b1@nixpkgs.nixlore.dev>
References: <116537@nixpkgs.nixlore.dev> <116537.patch.18ff588551b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116537#discussion_r595594201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -1,4 +1,5 @@
>  { lib, stdenv, fetchFromGitHub, rustPlatform, darwin, cmake

```suggestion
{ lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, cmake
```
