From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Thu, 03 Aug 2023 15:23:30 +0000
Message-ID: <246509.c1664188339@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1664188339
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have this problem with regular vscode (not vscode.fhs), installed with home-manager:
> 
> ```nix
>     vscode = {
>       enable = true;
>       enableExtensionUpdateCheck = true;
>       mutableExtensionsDir = true;
>       extensions = with pkgs.vscode-extensions; [
>         ms-vscode.cmake-tools
>         ms-dotnettools.csharp
>         llvm-vs-code-extensions.vscode-clangd
>       ];
>     };
> ```
> 
> EDIT: that's vscode version 1.80.2 installed from nixpkgs master

I think the problem here is not fhs at all. I'm currently running vscode via xwayland with the NIXOS_OZONE_WL flag turned off altogether.
