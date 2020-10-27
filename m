From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Tue, 27 Oct 2020 20:16:14 +0000
Message-ID: <101873.rc513002232@nixpkgs.nixlore.dev>
In-Reply-To: <101873.patch.9ed70c94e6f2@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev> <101873.patch.9ed70c94e6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#discussion_r513002232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -7,21 +7,21 @@ assert z3Support -> z3 != null && stdenv.lib.versionAtLeast z3.version "4.6.0";
>  assert cvc4Support -> cvc4 != null && cln != null && gmp != null;
>  
>  let
> -  jsoncppURL = "https://github.com/open-source-parsers/jsoncpp/archive/1.9.2.tar.gz";
> +  jsoncppURL = "https://github.com/open-source-parsers/jsoncpp/archive/1.9.3.tar.gz";
>    jsoncpp = fetchzip {
>      url = jsoncppURL;

```suggestion
  jsoncppVersion = "1.9.3";
  jsoncpp = fetchzip {
    url = "https://github.com/open-source-parsers/jsoncpp/archive/${jsoncppVersion }.tar.gz";
```
