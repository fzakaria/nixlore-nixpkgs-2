From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Thu, 10 Aug 2023 19:41:03 +0000
Message-ID: <238429.rc1290602773@nixpkgs.nixlore.dev>
In-Reply-To: <238429.rc1288600288@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.rc1288600288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1290602773
X-GitHub-Login: AndersonTorres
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

> Does it not work on macos or is it supposed to only work on linux?

Appimages are linux-only. MacOS uses other format.
