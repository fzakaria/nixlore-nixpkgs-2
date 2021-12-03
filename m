From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Fri, 03 Dec 2021 04:47:17 +0000
Message-ID: <148349.rc761643860@nixpkgs.nixlore.dev>
In-Reply-To: <148349.patch.20aea0a82391@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.patch.20aea0a82391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r761643860
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/f1viewer/default.nix b/pkgs/applications/video/f1viewer/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildGoModule, fetchFromGithub }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
