From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] taskwarrior: 2.5.2 -> 2.5.3
Date: Sat, 13 Feb 2021 23:50:44 +0000
Message-ID: <113056.rc575729192@nixpkgs.nixlore.dev>
In-Reply-To: <113056.patch.43a8b4525cc7@nixpkgs.nixlore.dev>
References: <113056@nixpkgs.nixlore.dev> <113056.patch.43a8b4525cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113056#discussion_r575729192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
> @@ -1,19 +1,33 @@
> [...]
> +let
> +  version = "2.5.3";
> +  sourceRoot = "task-${version}";
> +in
>  stdenv.mkDerivation rec {
>    pname = "taskwarrior";
> -  version = "2.5.2";
> +  inherit version sourceRoot;

```suggestion
  version = "2.5.3";

  sourceRoot = "task-${version}";
```
