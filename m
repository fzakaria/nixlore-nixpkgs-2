From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Thu, 10 Aug 2023 05:50:29 +0000
Message-ID: <248187.rc1289583989@nixpkgs.nixlore.dev>
In-Reply-To: <248187.patch.607f5c583594@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev> <248187.patch.607f5c583594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#discussion_r1289583989
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -269,6 +269,8 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage {
>    meta = with lib; {
>      homepage = "https://github.com/Azure/azure-cli";
>      description = "Next generation multi-platform command line experience for Azure";
> +    changelog = "https://github.com/MicrosoftDocs/azure-docs-cli/commit/a80f1a316226cf7801a25b7adb497ac13f875281";

```suggestion
    changelog = "https://github.com/MicrosoftDocs/azure-docs-cli/blob/main/docs-ref-conceptual/release-notes-azure-cli.md";
```
