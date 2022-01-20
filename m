From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Thu, 20 Jan 2022 21:22:00 +0000
Message-ID: <155146.rc789159879@nixpkgs.nixlore.dev>
In-Reply-To: <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.patch.a5b5ef0d37b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r789159879
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, jdk11
> +}:
> +
> +let year = "2021";
> +in stdenv.mkDerivation rec {
> +  pname = "pdfstudioviewer";
> +  version = "${year}.1.2";
> +  autoPatchelfIgnoreMissingDeps = false;

See https://github.com/NixOS/nixpkgs/pull/155938#discussion_r789148543.
