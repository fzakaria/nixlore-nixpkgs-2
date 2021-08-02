From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{text/typesetting}: replace name with pname&version
Date: Mon, 02 Aug 2021 14:35:08 +0000
Message-ID: <131709.rc681024692@nixpkgs.nixlore.dev>
In-Reply-To: <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
References: <131709@nixpkgs.nixlore.dev> <131709.patch.1a69d54885d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131709#discussion_r681024692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/catdocx/default.nix b/pkgs/tools/text/catdocx/default.nix
> @@ -1,7 +1,8 @@
>  { stdenv, lib, fetchFromGitHub, makeWrapper, unzip, catdoc }:
>  
>  stdenv.mkDerivation {
> -  name = "catdocx-20170102";
> +  pname = "catdocx";
> +  version = "2017-01-02";

```suggestion
  version = "unstable-2017-01-02";
```
