From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: fix wrapping of OpenDebugAD7
Date: Thu, 21 Apr 2022 14:54:51 +0000
Message-ID: <151228.rc855279471@nixpkgs.nixlore.dev>
In-Reply-To: <151228.patch.5285ac02c57b@nixpkgs.nixlore.dev>
References: <151228@nixpkgs.nixlore.dev> <151228.patch.5285ac02c57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151228#discussion_r855279471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -1,7 +1,9 @@
>  { lib, vscode-utils
> -, fetchurl, mono, writeScript, runtimeShell
> +, fetchurl, writeScript, runtimeShell
>  , jq, clang-tools
>  , gdbUseFixed ? true, gdb # The gdb default setting will be fixed to specified. Use version from `PATH` otherwise.
> +# dependencies for native binaries

```suggestion
```
