From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 13:17:41 +0000
Message-ID: <253579.rc1317270397@nixpkgs.nixlore.dev>
In-Reply-To: <253579.r1613312071@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.r1613312071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317270397
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "/usr/local" $out
> +  '';
> +
> +  buildPhase = ''
> +    make DESTDIR=$out install
> +  '';
> +
> +  installCheckPhase = ''

Not sure, are there hooks to run for this one ?
