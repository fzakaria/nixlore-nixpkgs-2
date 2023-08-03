From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Thu, 03 Aug 2023 08:11:15 +0000
Message-ID: <246509.c1663492656@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1663492656
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem with regular vscode (not vscode.fhs), installed with home-manager:
```nix
    vscode = {
      enable = true;
      enableExtensionUpdateCheck = true;
      mutableExtensionsDir = true;
      extensions = with pkgs.vscode-extensions; [
        ms-vscode.cmake-tools
        ms-dotnettools.csharp
        llvm-vs-code-extensions.vscode-clangd
      ];
    };
```

EDIT: that's vscode version 1.80.2 installed from nixpkgs master
