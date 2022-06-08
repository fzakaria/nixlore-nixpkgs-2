From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Wed, 08 Jun 2022 09:56:15 +0000
Message-ID: <176819.rc892162406@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc892135595@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc892135595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r892162406
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "LinusDierheimer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-FwcmtJRi5Kv4MheY2tuB74GA5TKS9evH0v0a1vebHgk=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Like neofetch, but much faster.";

Resolved
