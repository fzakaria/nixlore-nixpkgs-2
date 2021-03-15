From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.5p2 -> 1.9.6
Date: Mon, 15 Mar 2021 15:36:35 +0000
Message-ID: <116423.rc594444722@nixpkgs.nixlore.dev>
In-Reply-To: <116423.patch.b0d01a832a77@nixpkgs.nixlore.dev>
References: <116423@nixpkgs.nixlore.dev> <116423.patch.b0d01a832a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116423#discussion_r594444722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -58,7 +65,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall =
>      ''
> -    rm -f $out/share/doc/sudo/ChangeLog
> +      rm -f $out/share/doc/sudo/ChangeLog

```suggestion
      rm $out/share/doc/sudo/ChangeLog
```
we want to notice when the file is missing.
