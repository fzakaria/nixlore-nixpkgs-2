From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kics: init at 1.5.12
Date: Mon, 25 Jul 2022 17:09:20 +0000
Message-ID: <182841.rc929114071@nixpkgs.nixlore.dev>
In-Reply-To: <182841.patch.aa4613dc6c06@nixpkgs.nixlore.dev>
References: <182841@nixpkgs.nixlore.dev> <182841.patch.aa4613dc6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182841#discussion_r929114071
X-GitHub-Login: azahi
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

Please provide a comment on why is this disabled.
