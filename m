From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: 0.1.2 -> 0.2.0
Date: Fri, 11 Aug 2023 10:29:38 +0000
Message-ID: <248020.rc1291176340@nixpkgs.nixlore.dev>
In-Reply-To: <248020.patch.62e81bf6bf75@nixpkgs.nixlore.dev>
References: <248020@nixpkgs.nixlore.dev> <248020.patch.62e81bf6bf75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248020#discussion_r1291176340
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +  version = "0.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "ExpidusOS";
>      repo = "file-manager";
>      rev = version;
> -    sha256 = "sha256-aAPmwzNPgu08Ov9NyRW5bcj3jQzG9rpWwrABRyK2Weg=";
> +    sha256 = "sha256-p/bKVC1LpvVcyI3NYjQ//QL/6UutjVg649IZSmz4w9g=";

```suggestion
    hash = "sha256-p/bKVC1LpvVcyI3NYjQ//QL/6UutjVg649IZSmz4w9g=";
```
