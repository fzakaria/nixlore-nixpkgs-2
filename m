From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knoxite: init at 2020-06-15
Date: Sun, 12 Jul 2020 13:20:04 +0000
Message-ID: <92809.rc453315857@nixpkgs.nixlore.dev>
In-Reply-To: <92809.patch.2ce877cb29fa@nixpkgs.nixlore.dev>
References: <92809@nixpkgs.nixlore.dev> <92809.patch.2ce877cb29fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92809#discussion_r453315857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/knoxite/default.nix b/pkgs/tools/backup/knoxite/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "knoxite";
> +  version = "git-2020-06-15";

```suggestion
  version = "unstable-2020-06-15";
```
