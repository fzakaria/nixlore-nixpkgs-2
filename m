From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Mon, 21 Aug 2023 17:38:08 +0000
Message-ID: <248172.rc1300447672@nixpkgs.nixlore.dev>
In-Reply-To: <248172.rc1295510652@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.rc1295510652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1300447672
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bwa-mem2* $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Next version of the bwa-mem algorithm in bwa, a software package for mapping low-divergent sequences against a large reference genome";
> +    license     = licenses.mit;
> +    homepage    = "https://github.com/bwa-mem2/bwa-mem2/";

ah ok I see thanks, I can also use rec to have a recursive set! neat
