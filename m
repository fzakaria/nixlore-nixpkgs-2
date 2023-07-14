From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doq: init at 0.9.1
Date: Fri, 14 Jul 2023 14:49:51 +0000
Message-ID: <242754.rc1263826552@nixpkgs.nixlore.dev>
In-Reply-To: <242754.rc1263428418@nixpkgs.nixlore.dev>
References: <242754@nixpkgs.nixlore.dev> <242754.rc1263428418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242754#discussion_r1263826552
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/doq/default.nix b/pkgs/development/tools/misc/doq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "doq";
> +  version = "0.9.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "heavenshell";
> +    repo = "py-doq";
> +    rev = "refs/tags/${version}";

I like to specify "refs/tags" because some repositories have branches with names like versions.
