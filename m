From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Tue, 07 Feb 2023 22:04:52 +0000
Message-ID: <215137.rc1099313891@nixpkgs.nixlore.dev>
In-Reply-To: <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1099313891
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

#177698
```suggestion

ldflags = [ "-s" "-w" ];

```
