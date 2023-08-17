From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bowtie2: fix build on aarch64
Date: Thu, 17 Aug 2023 10:41:55 +0000
Message-ID: <227090.rc1297041861@nixpkgs.nixlore.dev>
In-Reply-To: <227090.rc1297036460@nixpkgs.nixlore.dev>
References: <227090@nixpkgs.nixlore.dev> <227090.rc1297036460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227090#discussion_r1297041861
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bowtie2/default.nix b/pkgs/applications/science/biology/bowtie2/default.nix
> @@ -8,19 +8,37 @@ stdenv.mkDerivation rec {
> [...]
>      description = "An ultrafast and memory-efficient tool for aligning sequencing reads to long reference sequences";
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Plus;
>      homepage = "http://bowtie-bio.sf.net/bowtie2";
> +    changelog = "https://github.com/BenLangmead/bowtie2/releases/tag/v${version}";
>      maintainers = with maintainers; [ rybern ];
>      platforms = platforms.all;
> -    broken = stdenv.isAarch64; # only x86 is supported

Thanks for your review!
I don't remember much about this PR. I'll check it later.
