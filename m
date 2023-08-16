From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa-mem2: init at version 2.2.1
Date: Wed, 16 Aug 2023 18:50:55 +0000
Message-ID: <248172.rc1296307162@nixpkgs.nixlore.dev>
In-Reply-To: <248172.rc1295521373@nixpkgs.nixlore.dev>
References: <248172@nixpkgs.nixlore.dev> <248172.rc1295521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248172#discussion_r1296307162
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bwa-mem2/default.nix b/pkgs/applications/science/biology/bwa-mem2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp bwa-mem2* $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Next version of the bwa-mem algorithm in bwa, a software package for mapping low-divergent sequences against a large reference genome";
> +    license     = licenses.mit;
> +    homepage    = "https://github.com/bwa-mem2/bwa-mem2/";
> +    platforms = [ "x86_64-linux" ];

yeah ok this seems doable with some preConfigure specific to x86_64-darwin, but I'll need some examples or directions for that.
