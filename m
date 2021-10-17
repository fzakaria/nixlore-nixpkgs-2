From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslimitchecker: init at 12.0.0
Date: Sun, 17 Oct 2021 07:00:53 +0000
Message-ID: <141518.rc730365879@nixpkgs.nixlore.dev>
In-Reply-To: <141518.rc730291640@nixpkgs.nixlore.dev>
References: <141518@nixpkgs.nixlore.dev> <141518.rc730291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730365879
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslimitchecker/default.nix b/pkgs/tools/admin/awslimitchecker/default.nix
> @@ -0,0 +1,58 @@
> +{ pkgs, lib, python3, fetchFromGitHub }:
> +
> +with pkgs; python3.pkgs.buildPythonApplication rec {

There's a duplicate `python3` in the suggestion, shouldn't that be

```suggestion
{ lib, python3, fetchFromGitHub }:

python3.pkgs.buildPythonApplication rec {
```
