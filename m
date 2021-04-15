From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Thu, 15 Apr 2021 16:38:24 +0000
Message-ID: <119469.rc614225679@nixpkgs.nixlore.dev>
In-Reply-To: <119469.rc613627340@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev> <119469.rc613627340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#discussion_r614225679
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/default.nix b/pkgs/applications/audio/pulseaudio-dlna/default.nix
> @@ -14,24 +31,34 @@ assert flacSupport -> flac != null;
> [...]
> +buildPythonApplication rec {
>    pname = "pulseaudio-dlna";
> -  version = "unstable-2017-11-01";
> +  version = "unstable-2021-01-21";
>  
>    src = fetchFromGitHub {
> -    owner = "masmu";
> +    owner = "Cygn";

Addressed in 03edc17
