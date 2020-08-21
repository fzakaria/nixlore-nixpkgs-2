From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolreader: init at 3.2.45
Date: Fri, 21 Aug 2020 19:46:42 +0000
Message-ID: <95923.rc474907096@nixpkgs.nixlore.dev>
In-Reply-To: <95923.patch.785df3a85a5f@nixpkgs.nixlore.dev>
References: <95923@nixpkgs.nixlore.dev> <95923.patch.785df3a85a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95923#discussion_r474907096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coolreader/default.nix b/pkgs/applications/misc/coolreader/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  buildInputs = [ qttools fribidi libunibreak ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/buggins/coolreader";
> +    description = "Cross platform open source e-book reader";
> +    license = licenses.gpl2Only; # see https://github.com/buggins/coolreader/issues/80

This comment says `-or-later`: https://github.com/buggins/coolreader/issues/80#issuecomment-483252783
