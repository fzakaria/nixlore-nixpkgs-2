From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Thu, 10 Aug 2023 20:48:21 +0000
Message-ID: <238429.rc1290663849@nixpkgs.nixlore.dev>
In-Reply-To: <238429.rc1288600288@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.rc1288600288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1290663849
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    inherit description;
> +    inherit homepage;
> +    inherit license;
> +    platforms = [ "x86_64-linux" ];

then please change it to `platforms = platforms.linux;`
