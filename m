From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cduce: init at 0.7.0-rc11
Date: Mon, 23 Jan 2023 07:46:25 +0000
Message-ID: <196049.rc1083726077@nixpkgs.nixlore.dev>
In-Reply-To: <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev> <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049#discussion_r1083726077
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cduce/common.nix b/pkgs/development/ocaml-modules/cduce/common.nix
> @@ -0,0 +1,13 @@
> +{ lib }:
> +
> +{
> +  version = "0.7.0-rc11";
> +  src = builtins.fetchGit {

```suggestion
{ lib, fetchgit }:

{
  version = "0.7.0-rc11";
  src = fetchgit {
```
