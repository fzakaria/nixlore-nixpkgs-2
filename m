From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Wed, 24 May 2023 14:57:17 +0000
Message-ID: <221861.rc1204323301@nixpkgs.nixlore.dev>
In-Reply-To: <221861.patch.4e79d6857e0a@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.patch.4e79d6857e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1204323301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oggvideotools/default.nix b/pkgs/tools/misc/oggvideotools/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.streamnik.de/oggvideotools.html";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ SuperSandro2000 ];
> +    broken = stdenv.isDarwin;

Can we add a very short comment with the reason?
