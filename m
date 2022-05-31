From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 31 May 2022 22:25:57 +0000
Message-ID: <175649.rc886176057@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886176057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -312,6 +317,7 @@ else let
>  
>        userHook = config.stdenv.userHook or null;
>        __ignoreNulls = true;
> +      inherit __structuredAttrs;
>  
>        inherit strictDeps;

```suggestion
      inherit __structuredAttrs strictDeps;
```
