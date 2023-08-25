From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Fri, 25 Aug 2023 09:05:09 +0000
Message-ID: <245719.rc1305400092@nixpkgs.nixlore.dev>
In-Reply-To: <245719.rc1304454120@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev> <245719.rc1304454120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1305400092
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djent/default.nix b/pkgs/tools/misc/djent/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = ''A reimplementation of the Fourmilab/John Walker random number test program
> +      ent with several improvements'';
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;

Now it does work on darwin (https://github.com/NixOS/nixpkgs/pull/245719/checks?check_run_id=16207102225) and also when cross-compiling locally for x86_64 netbsd and freebsd.
