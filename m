From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Thu, 10 Aug 2023 20:22:46 +0000
Message-ID: <245719.rc1290641068@nixpkgs.nixlore.dev>
In-Reply-To: <245719.r1572668647@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev> <245719.r1572668647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1290641068
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djent/default.nix b/pkgs/tools/misc/djent/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp djent $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = "A reimplementation of the Fourmilab/John Walker random number test program ent with several improvements";

nit: Use multiline strings `'' ''` and wrap the string at a sensible point
