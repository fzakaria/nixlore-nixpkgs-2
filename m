From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 16:34:57 +0000
Message-ID: <119928.rc616854342@nixpkgs.nixlore.dev>
In-Reply-To: <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
References: <119928@nixpkgs.nixlore.dev> <119928.patch.647960c60bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119928#discussion_r616854342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -1,17 +1,23 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ stdenv, lib, buildGoModule, fetchFromGitHub, pcsclite, pkg-config, darwin }:

```suggestion
{ stdenv, lib, buildGoModule, fetchFromGitHub, pcsclite, pkg-config, PCSC }:
```
