From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bars: init at 2023-08-08
Date: Sat, 19 Aug 2023 21:36:07 +0000
Message-ID: <247982.rc1299270774@nixpkgs.nixlore.dev>
In-Reply-To: <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
References: <247982@nixpkgs.nixlore.dev> <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247982#discussion_r1299270774
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-bars/default.nix b/pkgs/applications/version-management/git-bars/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, python3Packages, git }:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "git-bars";
> +  version = "2023-08-08";

```suggestion
  version = "unstable-2023-08-08";
```
