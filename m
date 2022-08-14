From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: init 0.5.0
Date: Sun, 14 Aug 2022 13:23:05 +0000
Message-ID: <151216.rc945289733@nixpkgs.nixlore.dev>
In-Reply-To: <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
References: <151216@nixpkgs.nixlore.dev> <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151216#discussion_r945289733
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, python3Packages
> +, poetry
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Depends on my suggestion below.
```suggestion
, fetchFromGitHub
, buildPythonApplication
, poetry
}:

buildPythonApplication rec {
```
