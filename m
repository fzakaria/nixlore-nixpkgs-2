From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Thu, 10 Aug 2023 20:21:04 +0000
Message-ID: <245719.rc1290639502@nixpkgs.nixlore.dev>
In-Reply-To: <245719.r1572668647@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev> <245719.r1572668647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1290639502
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djent/default.nix b/pkgs/tools/misc/djent/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/bin
> +    cp djent $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = "A reimplementation of the Fourmilab/John Walker random number test program ent with several improvements";
> +    license = with lib.licenses; [ gpl2Only ];

nit:
```suggestion
    license = lib.licenses.gpl2Only;
```
