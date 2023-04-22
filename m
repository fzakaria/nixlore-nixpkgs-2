From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vscode: bump some extensions
Date: Sat, 22 Apr 2023 17:10:38 +0000
Message-ID: <227038.rc1174440155@nixpkgs.nixlore.dev>
In-Reply-To: <227038.rc1174436022@nixpkgs.nixlore.dev>
References: <227038@nixpkgs.nixlore.dev> <227038.rc1174436022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227038#discussion_r1174440155
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -821,9 +824,24 @@ let
>          mktplcRef = {
>            name = "phptools-vscode";
>            publisher = "devsense";
> -          version = "1.33.12924";
> -          sha256 = "sha256-ImaGkIe+MTO/utfVh3Giu0+jTSN0mmhgg6LvOod1suE=";
> +          version = "1.33.12980";
> +          sha256 = "sha256-wypPXiykubY33Ve/EMgmbvQe+KYaY70BZsZW77GuqDs=";
> +          arch = "linux-x64";

```nix
let
sources = {
 "x86_64-linux" = {
    arch = "linux-x86"; url = "..."; hash = "...";
  };
};
in sources.${stdenv.system}
```


But look for more detailed examples elsewhere in nixpkgs
