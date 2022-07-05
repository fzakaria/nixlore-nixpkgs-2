From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Tue, 05 Jul 2022 09:22:25 +0000
Message-ID: <178513.rc913581076@nixpkgs.nixlore.dev>
In-Reply-To: <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r913581076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
> @@ -1,7 +1,9 @@
>  { lib, vscode-utils
> -, fetchurl, mono, writeScript, runtimeShell
> +, fetchurl, writeScript, runtimeShell
>  , jq, clang-tools
>  , gdbUseFixed ? true, gdb # The gdb default setting will be fixed to specified. Use version from `PATH` otherwise.
> +# dependencies for native binaries

```suggestion
```
