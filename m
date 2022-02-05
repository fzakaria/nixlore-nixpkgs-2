From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 05 Feb 2022 10:10:15 +0000
Message-ID: <141883.rc800042405@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc797615926@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc797615926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r800042405
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvg-headers/default.nix b/pkgs/development/libraries/openvg-headers/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "OpenVG Header files and API registry";
> +    homepage    = "https://www.khronos.org/registry/OpenVG/";
> +    platforms   = platforms.linux;
> +    license     = licenses.asl20; # assume same license as vulkan-headers
> +    #maintainers = [ maintainers.ralith ];

moving openvg to separate PR, not-yet needed for qt6
