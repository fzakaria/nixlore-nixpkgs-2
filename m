From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.2 -> unstable-2022-03-07
Date: Mon, 14 Mar 2022 09:08:37 +0000
Message-ID: <153229.rc825724793@nixpkgs.nixlore.dev>
In-Reply-To: <153229.rc825522399@nixpkgs.nixlore.dev>
References: <153229@nixpkgs.nixlore.dev> <153229.rc825522399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153229#discussion_r825724793
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
> @@ -4,16 +4,16 @@
> [...]
> +    sha256 = "sha256-xIJCzEHQJ2kHRbT4Ejrb5R5e/VqjKrklV7XneZIiyUg=";
>    };
>  
> -  cargoSha256 = "161lz96a52s53rhhkxxhcg41bsmh8w6rv6nl8gwqmg3biszy7hah";
> +  cargoSha256 = "sha256-2Yhnacsx8EWsfZfcfKhV687cblyFDmsfdqGZoK6Lulo=";
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl curl ]

Good find! Addressed in c9f623a970cdea3e897e1ceec59854b72a2a1742
