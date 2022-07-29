From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Fri, 29 Jul 2022 14:30:01 +0000
Message-ID: <183385.rc933332564@nixpkgs.nixlore.dev>
In-Reply-To: <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
References: <183385@nixpkgs.nixlore.dev> <183385.patch.96b6d213cc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385#discussion_r933332564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools-csharp/default.nix
> @@ -1,65 +1,74 @@
> [...]
> -  # Include the aarch64-darwin debugger binaries on x86_64-darwin.  Even though OmniSharp will be
> -  # running under Rosetta 2, debugging will fail to start if both sets of binaries are not present.
> -    (rtDepsBinSrcs."Debugger__aarch64-darwin")
> -  ];
> -  razor = rtDepBinSrcByName "Razor";
> +  vsixInfo = {
> +    x86_64-linux = {
> +      url = "https://github.com/OmniSharp/omnisharp-vscode/releases/download/v1.25.0/csharp-1.25.0-linux-x64.vsix";

Please substitute the version numbers.
