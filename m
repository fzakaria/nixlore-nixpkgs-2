From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legdur: init at 0.3.0
Date: Thu, 16 Feb 2023 17:16:04 +0000
Message-ID: <215172.rc1108791924@nixpkgs.nixlore.dev>
In-Reply-To: <215172.rc1103697120@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev> <215172.rc1103697120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172#discussion_r1108791924
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.3.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-IKwEL5TKDDMX5AunRZI04MNAuv/w1pD39in8+j41P4Q=";
> +  };
> +
> +  cargoSha256 = "sha256-JLiAwgghgaoINEo10My2Tc6vG9iaNL1mOe4fG/udcGw=";

Using `cargoHash` instead.
