From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Thu, 07 Jul 2022 13:54:16 +0000
Message-ID: <178513.rc915903421@nixpkgs.nixlore.dev>
In-Reply-To: <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r915903421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
> @@ -1,6 +1,9 @@
> -{ publisher, name, version, sha256 ? "" }:
> +{ publisher, name, version, arch ? "", sha256 ? "" }:

```suggestion
{ lib }

{ publisher, name, version, arch ? "", sha256 ? "" }:
```
We can't do this, right? If not then we can use if else to save us all the changes.
