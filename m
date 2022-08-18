From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemix: init at 1.13
Date: Thu, 18 Aug 2022 00:24:59 +0000
Message-ID: <181954.rc948548108@nixpkgs.nixlore.dev>
In-Reply-To: <181954.rc930437060@nixpkgs.nixlore.dev>
References: <181954@nixpkgs.nixlore.dev> <181954.rc930437060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181954#discussion_r948548108
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/treemix/default.nix b/pkgs/applications/science/biology/treemix/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ zlib gsl boost ];
> +
> +  meta = with lib ; {
> +    description = "Inference of patterns of population splitting and mixing from genome-wide allele frequency data";
> +    homepage = "https://bitbucket.org/nygcresearch/treemix/wiki/Home";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.bzizou ];
> +    platforms = platforms.all;

@bzizou please resolve this.
