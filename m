From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chenglou92.rescript-vscode: 1.3.0 -> 1.6.0
Date: Mon, 18 Jul 2022 21:44:22 +0000
Message-ID: <181996.rc923887289@nixpkgs.nixlore.dev>
In-Reply-To: <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
References: <181996@nixpkgs.nixlore.dev> <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181996#discussion_r923887289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rescript/default.nix b/pkgs/applications/editors/vscode/extensions/rescript/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, vscode-utils, callPackage }:
>  let
> -  rescript-editor-analysis = (callPackage ./rescript-editor-analysis.nix { });
> +  version = "1.4.0";
> +  rescript-editor-analysis = (callPackage ./rescript-editor-analysis.nix { extensionVersion = version; });

```suggestion
  rescript-editor-analysis = (callPackage ./rescript-editor-analysis.nix { inherit version; });
```
