From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legdur: init at 0.3.0
Date: Sat, 11 Feb 2023 22:55:54 +0000
Message-ID: <215172.rc1103707363@nixpkgs.nixlore.dev>
In-Reply-To: <215172.rc1103697566@nixpkgs.nixlore.dev>
References: <215172@nixpkgs.nixlore.dev> <215172.rc1103697566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215172#discussion_r1103707363
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/legdur/default.nix b/pkgs/tools/misc/legdur/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-IKwEL5TKDDMX5AunRZI04MNAuv/w1pD39in8+j41P4Q=";
> +  };
> +
> +  cargoSha256 = "sha256-JLiAwgghgaoINEo10My2Tc6vG9iaNL1mOe4fG/udcGw=";
> +
> +  meta = with lib; {
> +    description = "keep your legacy durable, detect changes to your directories over time";

That might be to long for a description -> longDescription instead.
I've used the description in `Cargo.toml`.
