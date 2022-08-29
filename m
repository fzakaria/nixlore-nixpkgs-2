From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabai: 3.3.10 -> 4.0.2
Date: Mon, 29 Aug 2022 09:09:30 +0000
Message-ID: <188781.rc957072267@nixpkgs.nixlore.dev>
In-Reply-To: <188781.patch.fa68a4b2e678@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev> <188781.patch.fa68a4b2e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781#discussion_r957072267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,25 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, darwin, xxd }:
> +{ lib, stdenv }:

```suggestion
{ lib, stdenv, fetchzip }:
```
