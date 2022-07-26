From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemix: init at 1.13
Date: Tue, 26 Jul 2022 21:42:40 +0000
Message-ID: <181954.rc930437060@nixpkgs.nixlore.dev>
In-Reply-To: <181954.patch.7c09cfdc1ad7@nixpkgs.nixlore.dev>
References: <181954@nixpkgs.nixlore.dev> <181954.patch.7c09cfdc1ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181954#discussion_r930437060
X-GitHub-Login: Mindavi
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

Pretty sure this needs to be either `platforms.linux` or `platforms.unix`
