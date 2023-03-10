From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.3.14493
Date: Fri, 10 Mar 2023 23:03:12 +0000
Message-ID: <220541.rc1132956526@nixpkgs.nixlore.dev>
In-Reply-To: <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
References: <220541@nixpkgs.nixlore.dev> <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220541#discussion_r1132956526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, runCommand
> +, appimageTools
> +, patchelf
> +}:
> +let
> +  pname = "jetbrains-toolbox";
> +  version = "1.27.3.14493";
> +  name = "jetbrains-toolbox";

```suggestion

```
