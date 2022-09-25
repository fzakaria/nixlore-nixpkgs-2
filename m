From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humility: init at unstable-2022-09-15
Date: Sun, 25 Sep 2022 00:20:40 +0000
Message-ID: <192842.rc979334067@nixpkgs.nixlore.dev>
In-Reply-To: <192842.patch.63d54a85c19b@nixpkgs.nixlore.dev>
References: <192842@nixpkgs.nixlore.dev> <192842.patch.63d54a85c19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192842#discussion_r979334067
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "d336c21c7b6da7f8203a9331c7657581de2bc6ad";
> +    sha256 = "sha256-yW7QcxTWbL2YsV2bvfhbqQ2nawlPQbYxBfIGCWo28GY=";
> +  };
> +
> +  cargoSha256 = "sha256-UhO8VO3OCfYc8Xq/P+l9f5ZrhOD/TBzSClAeAXLJLlc=";
> +
> +  meta = with lib; {

Would you be willing to add yourself as a maintainer of this package?
