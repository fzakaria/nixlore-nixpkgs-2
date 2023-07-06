From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 16:30:38 +0000
Message-ID: <241741.rc1254673700@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254673700
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, fetchFromGitHub, zigPackages }:
> +zigPackages.buildZigPackage {

```suggestion
zigPackages.buildZigPackage rec {
```
