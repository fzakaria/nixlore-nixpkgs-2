From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aacgain: 1.9.0 -> 2.0.0
Date: Fri, 02 Dec 2022 20:34:02 +0000
Message-ID: <203130.rc1038511070@nixpkgs.nixlore.dev>
In-Reply-To: <203130.patch.c27f6444ac47@nixpkgs.nixlore.dev>
References: <203130@nixpkgs.nixlore.dev> <203130.patch.c27f6444ac47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203130#discussion_r1038511070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,68 +1,36 @@
> [...]
> -  '';
> -
> -  installPhase = ''
> -    install -D aacgain/aacgain "$out/bin/aacgain"
> -  '';
> +  nativeBuildInputs = [
> +    cmake
> +    autoconf

autoconf and cmake? Thats normally not done
