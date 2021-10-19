From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:57:17 +0000
Message-ID: <141883.rc731592762@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.37741fd65c1e@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.37741fd65c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731592762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg-headers/default.nix b/pkgs/development/libraries/openvg-headers/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "OpenVG-Registry";
> +    rev = "7a3bd5f4ae8243db01ff6ba703bc84d0ac2c1dc3";
> +    sha256 = "5GTrTvQshyRB0w0sEuKDJjiDnWHswudNMb4XPGBVS6E=";
> +  };
> +
> +  buildPhase = ":";

Please use ``dontBuild = true;``
