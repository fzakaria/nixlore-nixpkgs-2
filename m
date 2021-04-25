From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.2 -> 2.6.6
Date: Sun, 25 Apr 2021 19:33:35 +0000
Message-ID: <120610.rc619864725@nixpkgs.nixlore.dev>
In-Reply-To: <120610.patch.932adda8a771@nixpkgs.nixlore.dev>
References: <120610@nixpkgs.nixlore.dev> <120610.patch.932adda8a771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120610#discussion_r619864725
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
> @@ -1,44 +1,19 @@
> [...]
>    securityDependency =
>      if stdenv.isDarwin then xmlsec
>      else pam;
>  
> -in stdenv.mkDerivation {
> -  name = "oath-toolkit-2.6.2";
> +in stdenv.mkDerivation rec {
> +  name = "oath-toolkit-2.6.6";

```suggestion
  pname = "oath-toolkit"
  version = "2.6.6";
```
