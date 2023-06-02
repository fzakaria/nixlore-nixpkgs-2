From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] has: init at 1.4.0
Date: Fri, 02 Jun 2023 20:32:53 +0000
Message-ID: <202338.rc1214811476@nixpkgs.nixlore.dev>
In-Reply-To: <202338.patch.7b006dd9b84d@nixpkgs.nixlore.dev>
References: <202338@nixpkgs.nixlore.dev> <202338.patch.7b006dd9b84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202338#discussion_r1214811476
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/has/default.nix b/pkgs/applications/misc/has/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub }:

```suggestion
{ lib, stdenvNoCC, fetchFromGitHub }:
```
