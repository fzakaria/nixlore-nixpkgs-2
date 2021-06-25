From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShellNoCC: init
Date: Fri, 25 Jun 2021 06:01:41 +0000
Message-ID: <128065.rc658496169@nixpkgs.nixlore.dev>
In-Reply-To: <128065.patch.9b3091a94cad@nixpkgs.nixlore.dev>
References: <128065@nixpkgs.nixlore.dev> <128065.patch.9b3091a94cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128065#discussion_r658496169
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -622,6 +622,7 @@ in
>      };
>  
>    mkShell = callPackage ../build-support/mkshell { };
> +  mkShellNoCC = mkShell.override { stdenv = stdenv.NoCC; };

```suggestion
  mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
```
