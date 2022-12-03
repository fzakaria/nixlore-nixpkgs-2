From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-code-generator: init at 0.25.4
Date: Sat, 03 Dec 2022 15:53:45 +0000
Message-ID: <203926.rc1038801857@nixpkgs.nixlore.dev>
In-Reply-To: <203926.r1203497251@nixpkgs.nixlore.dev>
References: <203926@nixpkgs.nixlore.dev> <203926.r1203497251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203926#discussion_r1038801857
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/code-generator/default.nix b/pkgs/applications/networking/cluster/code-generator/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub, git }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:
```
