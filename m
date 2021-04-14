From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2019-02-09
Date: Wed, 14 Apr 2021 22:29:03 +0000
Message-ID: <119469.rc613627340@nixpkgs.nixlore.dev>
In-Reply-To: <119469.patch.658f02b5ca10@nixpkgs.nixlore.dev>
References: <119469@nixpkgs.nixlore.dev> <119469.patch.658f02b5ca10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119469#discussion_r613627340
X-GitHub-Login: SuperSandro2000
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

I am not sure if we should use this fork.
