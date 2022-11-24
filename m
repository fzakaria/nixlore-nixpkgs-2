From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Thu, 24 Nov 2022 23:23:29 +0000
Message-ID: <202714.rc1031907511@nixpkgs.nixlore.dev>
In-Reply-To: <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.patch.00d09000d76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1031907511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +	buildInputs = [
> +		flex
> +	];
> +
> +	meta = with lib; {
> +		description = "Data description language. A mixture of python, json, patch, wml, yaml and some new ideas";
> +		longDescription = ''
> +			Nyan stores hierarchical objects with key-value pairs in a database with the key idea that changes in a parent affect all children.We created nyan because there existed no suitable language to properly represent the enormous complexity of storing the data for openage.

Break this in 80-column (80 characters) limit.
