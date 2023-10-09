From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glow: 1.5.0 -> 1.5.1
Date: Mon, 09 Oct 2023 08:16:30 +0000
Message-ID: <257931.rc1349985948@nixpkgs.nixlore.dev>
In-Reply-To: <257931.rc1349965308@nixpkgs.nixlore.dev>
References: <257931@nixpkgs.nixlore.dev> <257931.rc1349965308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257931#discussion_r1349985948
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -3,19 +3,28 @@
> [...]
> -    sha256 = "sha256-CI0S9XJtJQClpQvI6iSb5rcHafEUwr2V6+Fq560lRfM=";
> +    hash = "sha256-12UziCf3BO1z+W02slNCCvXhIkvZuVgXk++BdHG3gDI=";
>    };
>  
> -  vendorHash = "sha256-2QrHBbhJ04r/vPK2m8J2KZSFrREDCc18tlKd7evghBc=";
> +  vendorHash = "sha256-xxFC87t12bZKea9Snscul+xx8IGFAcoIr9Z8wxHL7nM=";
> +
> +  # Remove whenever https://github.com/charmbracelet/glow/pull/496 is merged and a release with it is available

fixed in https://github.com/NixOS/nixpkgs/pull/257931/commits/4f1206ff05bd5601e6f05439cbc216915e0e52f9
