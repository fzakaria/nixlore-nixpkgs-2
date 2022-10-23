From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: add a few popular extensions
Date: Sun, 23 Oct 2022 14:33:36 +0000
Message-ID: <197371.rc1002720372@nixpkgs.nixlore.dev>
In-Reply-To: <197371.patch.efdcbdfc251f@nixpkgs.nixlore.dev>
References: <197371@nixpkgs.nixlore.dev> <197371.patch.efdcbdfc251f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197371#discussion_r1002720372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1774,6 +1774,40 @@ let
> [...]
>        ms-vscode.cpptools = callPackage ./cpptools { };
>  
> +      ms-vscode.cmake-tools = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "cmake-tools";
> +          publisher = "ms-vscode";
> +          version = "1.13.17";
> +          sha256 = "0szgwqlj2cbww7ciykv5za3ldj4kw1xfvrq6bfh4mdq7xdb2k523";

```suggestion
          sha256 = "sha256-RF4KTHXnYBfRCD06GYmprwJNkdplyZyk4ioq5Nu+UDM=";
```
