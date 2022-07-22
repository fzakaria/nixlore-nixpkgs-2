From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.17.0 -> 2.17.3
Date: Fri, 22 Jul 2022 04:44:56 +0000
Message-ID: <177104.rc927284791@nixpkgs.nixlore.dev>
In-Reply-To: <177104.patch.0214dbd026e7@nixpkgs.nixlore.dev>
References: <177104@nixpkgs.nixlore.dev> <177104.patch.0214dbd026e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177104#discussion_r927284791
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation {
>      mkdir -p $out
>      cp -R * $out/
>      echo $libPath
> -  '' + lib.optionalString(stdenv.isLinux) ''
> +  '' + lib.optionalString (stdenv.isLinux) ''

Formatting changes, even if "correct", ideally should be in their own commits.

```suggestion
  '' + lib.optionalString(stdenv.isLinux) ''
```
