From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Fri, 18 Aug 2023 02:49:51 +0000
Message-ID: <230596.rc1297930690@nixpkgs.nixlore.dev>
In-Reply-To: <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev> <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#discussion_r1297930690
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "test_compare_no_such_file"
> +    "test_do_sourmash_index_multiscaled_rescale_fail"
> +    "test_metagenome_kreport_out_fail"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Quickly search, compare, and analyze genomic and metagenomic data sets";
> +    homepage = "https://sourmash.bio";

```suggestion
    homepage = "https://sourmash.bio";
    changelog = "https://github.com/sourmash-bio/sourmash/releases/tag/v${version}";
```
Adding the `meta.changelog` is helpful for future updates.
