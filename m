From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslimitchecker: init at 12.0.0
Date: Sat, 16 Oct 2021 17:39:04 +0000
Message-ID: <141518.rc730291640@nixpkgs.nixlore.dev>
In-Reply-To: <141518.patch.ac117c51694b@nixpkgs.nixlore.dev>
References: <141518@nixpkgs.nixlore.dev> <141518.patch.ac117c51694b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730291640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslimitchecker/default.nix b/pkgs/tools/admin/awslimitchecker/default.nix
> @@ -0,0 +1,58 @@
> +{ pkgs, lib, python3, fetchFromGitHub }:
> +
> +with pkgs; python3.pkgs.buildPythonApplication rec {

```suggestion
{ python3, lib, python3, fetchFromGitHub }:

python3.pkgs.buildPythonApplication rec {
```
