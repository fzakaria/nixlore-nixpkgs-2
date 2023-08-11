From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Fri, 11 Aug 2023 14:10:20 +0000
Message-ID: <245757.rc1291389424@nixpkgs.nixlore.dev>
In-Reply-To: <245757.rc1290643349@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.rc1290643349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1291389424
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "djenrandom";
> +    rev = "${version}";
> +    sha256 = "sha256-r5UT8z8vvFZDffsl6CqBXuvBaZ/sl1WLxJi26CxkpAw=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp djenrandom $out/bin

Also changed
