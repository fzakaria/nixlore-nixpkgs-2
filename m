From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Fri, 11 Aug 2023 14:10:12 +0000
Message-ID: <245757.rc1291389278@nixpkgs.nixlore.dev>
In-Reply-To: <245757.rc1290639696@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.rc1290639696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1291389278
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/bin
> +    cp djenrandom $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.deadhat.com/";
> +    description = "A C program to generate random data using several random models, with parameterized non uniformities and flexible output formats";
> +    license = with lib.licenses; [ gpl2Only ];

I have changed it how you suggested.
