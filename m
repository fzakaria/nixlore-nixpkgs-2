From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback-machine-archiver: init at 1.9.1
Date: Mon, 09 May 2022 13:56:06 +0000
Message-ID: <171981.rc868043757@nixpkgs.nixlore.dev>
In-Reply-To: <171981.patch.9ec90a2d9321@nixpkgs.nixlore.dev>
References: <171981@nixpkgs.nixlore.dev> <171981.patch.9ec90a2d9321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171981#discussion_r868043757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback-machine-archiver/default.nix b/pkgs/tools/misc/wayback-machine-archiver/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "wayback-machine-archiver";
> +  version = "1.9.1";
> +
> +  # pypi doesn't include tests

```suggestion
```
