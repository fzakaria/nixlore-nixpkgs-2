From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Wed, 11 Aug 2021 14:34:36 +0000
Message-ID: <118360.rc686892713@nixpkgs.nixlore.dev>
In-Reply-To: <118360.patch.c1e1b20d912f@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev> <118360.patch.c1e1b20d912f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#discussion_r686892713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -93,5 +94,11 @@ in
>          grep -q "VSCODE_PATH='$out/lib/vscode'" $out/bin/${executableName} # check if sed succeeded
>        '';
>  
> +    preFixup = ''
> +      eval gappsWrapperArgs+=(

```suggestion
      gappsWrapperArgs+=(
```
