From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Fri, 11 Aug 2023 16:25:55 +0000
Message-ID: <248187.rc1291562110@nixpkgs.nixlore.dev>
In-Reply-To: <248187.rc1289583989@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev> <248187.rc1289583989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#discussion_r1291562110
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -269,6 +269,8 @@ py.pkgs.toPythonApplication (py.pkgs.buildAzureCliPackage {
>    meta = with lib; {
>      homepage = "https://github.com/Azure/azure-cli";
>      description = "Next generation multi-platform command line experience for Azure";
> +    changelog = "https://github.com/MicrosoftDocs/azure-docs-cli/commit/a80f1a316226cf7801a25b7adb497ac13f875281";

You didn't refer to the filename and referring to the latest changelog avoids having to change it and users can find the versions themselves.
