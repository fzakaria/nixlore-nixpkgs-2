From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfstudio change java
Date: Fri, 21 Jan 2022 01:29:23 +0000
Message-ID: <155938.rc789273506@nixpkgs.nixlore.dev>
In-Reply-To: <155938.rc789148543@nixpkgs.nixlore.dev>
References: <155938@nixpkgs.nixlore.dev> <155938.rc789148543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155938#discussion_r789273506
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,82 +1,78 @@
> [...]
> +let year = "2021";
> +in
> +stdenv.mkDerivation rec {
>    pname = "pdfstudio";
> -  version = "${year}.${major}.${minor}";
> -  autoPatchelfIgnoreMissingDeps = true;
> +  version = "${year}.1.2";
> +  autoPatchelfIgnoreMissingDeps = false;

I removed `autoPatchelfIgnoreMissingDeps = false;`
