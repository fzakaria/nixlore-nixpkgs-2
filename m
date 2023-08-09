From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Wed, 09 Aug 2023 14:32:58 +0000
Message-ID: <238429.rc1288597496@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1288597496
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      cp "${contents}/${pname}.desktop" "$out/share/applications/"
> +      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    inherit description;
> +    inherit homepage;
> +    inherit license;

please replace those with the actual attributes like shown above.
