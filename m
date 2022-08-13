From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: 6.61 -> 6.65
Date: Sat, 13 Aug 2022 11:37:58 +0000
Message-ID: <184663.rc945129684@nixpkgs.nixlore.dev>
In-Reply-To: <184663.patch.7b893642e866@nixpkgs.nixlore.dev>
References: <184663@nixpkgs.nixlore.dev> <184663.patch.7b893642e866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184663#discussion_r945129684
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -19,12 +19,12 @@
> [...]
> +  version = "6.64";
>  
>    src = fetchurl {
>      url = "https://www.reaper.fm/files/${lib.versions.major version}.x/reaper${builtins.replaceStrings ["."] [""] version}_linux_${stdenv.hostPlatform.qemuArch}.tar.xz";
>      hash = {
> -      x86_64-linux = "sha256-Lp2EVky1+ruc86LdMmvhZIisoYl0OxdkVnN3h/u09IQ=";
> +      x86_64-linux = "sha256-pg4cqhfIhtHKW4x/p/QTeZBqVIZW6DbsHFRvqt8fhNQ=";
>        aarch64-linux = "sha256-sPLCMA//xAdWXjY7++R6eLWS56Zi0u+9ju7JlICGvVc=";

This is not updated.
