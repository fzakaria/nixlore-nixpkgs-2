From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Thu, 14 Apr 2022 19:10:34 +0000
Message-ID: <162931.rc850731552@nixpkgs.nixlore.dev>
In-Reply-To: <162931.rc850696242@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.rc850696242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r850731552
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-desmume/default.nix b/pkgs/development/python-modules/py-desmume/default.nix
> @@ -3,33 +3,24 @@
> [...]
> -  '';
> -
>    buildInputs = [ GitPython libpcap SDL2 alsa-lib soundtouch openal ];
>    nativeBuildInputs = [ meson ninja pkg-config ];
>    propagatedBuildInputs = [ pillow pygobject3 ];
>  
> +  patchPhase = "ls .";
> +

Thank. Fixed.
