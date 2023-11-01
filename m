From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Wed, 01 Nov 2023 12:55:02 +0000
Message-ID: <247476.rc1378764137@nixpkgs.nixlore.dev>
In-Reply-To: <247476.r1708074653@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.r1708074653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1378764137
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spip/default.nix b/pkgs/applications/science/biology/spip/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    url = transcriptome-url + "/transcriptome_hg19.RData";
> +    sha256 = "sha256-E8UmHoNoySSIde+TRE6bxVP0PrccpKDvIHBGCvWnYOw=";
> +  };
> +
> +  transcriptome38 = fetchurl {
> +    url = transcriptome-url + "/transcriptome_hg38.RData";
> +    sha256 = "sha256-mQMMZVN1byXMYjFoRdezmoZtnhUur2CHOP/j/pmw8as=";
> +  };

Note to other reviewers: downloading these files takes way longer than expected for 800 MB.
