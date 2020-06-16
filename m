From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 18:17:55 +0000
Message-ID: <90624.rc441050735@nixpkgs.nixlore.dev>
In-Reply-To: <90624.rc441026199@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.rc441026199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441050735
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sha256 = "1dd4d91yjmp7xfjcjlam8l55r4963ypjgll97n4gjvl72m1fq856";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Photoelectronic microtonal/spectral musical instrument";
> +    homepage = "https://warmplace.ru/soft/ans/";
> +    license = licenses.free;
> +    platforms = platforms.linux;

> How about Darwin? In theory it runs there too, though I don't have the means of testing it myself.

Alright, guess it's fine to keep it disabled than.
