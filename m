From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Wed, 24 May 2023 15:47:32 +0000
Message-ID: <221861.rc1204422581@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1204323301@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1204323301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1204422581
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oggvideotools/default.nix b/pkgs/tools/misc/oggvideotools/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.streamnik.de/oggvideotools.html";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ SuperSandro2000 ];
> +    broken = stdenv.isDarwin;

This is done
