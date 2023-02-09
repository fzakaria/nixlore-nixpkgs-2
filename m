From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Thu, 09 Feb 2023 20:57:28 +0000
Message-ID: <215137.rc1102017395@nixpkgs.nixlore.dev>
In-Reply-To: <215137.rc1099313891@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.rc1099313891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1102017395
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "der-ascii";
> +    rev = "a31891b88eb633a70d69e413cb4061a2576ebecc";
> +    sha256 = "0pm368nim12akp55x13nk8vzjw92yzj27jvqsckgbzws5vbgrvld";
> +  };
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +

When this issue will be resolved, there will be a tree-wide removal of these flags. For the time being adding these flags manually is highly suggested. Nixpkgs won't supply separate debug symbols for packages, it was discussed on occasion here and there.
