From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Mon, 17 Jan 2022 23:46:12 +0000
Message-ID: <155146.rc786334716@nixpkgs.nixlore.dev>
In-Reply-To: <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r786334716
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  jdk11
> +  }:
> +
> +let
> +  year = "2021";
> +  major = "1";
> +  minor = "2";
> +in stdenv.mkDerivation rec {

```suggestion
let
  year = "2021";
in stdenv.mkDerivation rec {
```
