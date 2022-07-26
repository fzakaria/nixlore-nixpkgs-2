From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kics: init at 1.5.12
Date: Tue, 26 Jul 2022 02:58:57 +0000
Message-ID: <182841.rc929480690@nixpkgs.nixlore.dev>
In-Reply-To: <182841.rc929114071@nixpkgs.nixlore.dev>
References: <182841@nixpkgs.nixlore.dev> <182841.rc929114071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182841#discussion_r929480690
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/kics/default.nix b/pkgs/tools/admin/kics/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "kics";
> +    rev = "v${version}";
> +    sha256 = "sha256-jHspStyjq5T9jzYDRYaf2gOI4F/X+h4nDn0PFUOHoBY=";
> +  };
> +
> +  vendorSha256 = "sha256-q5NuuP04kOoLVj210s17fIW2cxrsC/tAyET8YYGai0M=";
> +
> +  doCheck = false;

removed, it was copied from different pkg.
