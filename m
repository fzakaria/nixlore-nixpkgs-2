From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Fri, 10 Mar 2023 00:09:54 +0000
Message-ID: <220370.rc1131783693@nixpkgs.nixlore.dev>
In-Reply-To: <220370.patch.177028285854@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.patch.177028285854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1131783693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kstart/default.nix b/pkgs/tools/security/kstart/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, keyutils
> +, enableSetPAG ? false
> +}:
> +
> +let
> +  pname = "kstart";
> +in stdenv.mkDerivation (finalAttrs: {
> +  inherit pname;

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "kstart";
```
