From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Init: coqPackages.vcfloat at v2.1.1
Date: Fri, 29 Sep 2023 18:32:40 +0000
Message-ID: <257959.rc1341687032@nixpkgs.nixlore.dev>
In-Reply-To: <257959.rc1341044511@nixpkgs.nixlore.dev>
References: <257959@nixpkgs.nixlore.dev> <257959.rc1341044511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257959#discussion_r1341687032
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vcfloat/default.nix b/pkgs/development/coq-modules/vcfloat/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  releaseRev = v: "v${v}";
> +  propagatedBuildInputs = [ interval compcert flocq bignums ];
> +  meta = {
> +    description =
> +      "VCFloat is a tool for Coq proofs about floating-point round-off error.";
> +    maintainers = with maintainers; [ quinn-dougherty ];
> +  };
> +}

thanks! I was careful to disable format on save for preexisting files, didn't know it was a priority for new files. Will cover for next commit.
