From: "edlimerkaj" <edlimerkaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hostess 0.5.2
Date: Thu, 12 Aug 2021 14:29:55 +0000
Message-ID: <132894.rc687768054@nixpkgs.nixlore.dev>
In-Reply-To: <132894.rc684245161@nixpkgs.nixlore.dev>
References: <132894@nixpkgs.nixlore.dev> <132894.rc684245161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132894#discussion_r687768054
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hostess/default.nix b/pkgs/development/tools/hostess/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  subPackages = ["."];
> +
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  meta = with lib; {
> +    description = "An idempotent command-line utility for managing your /etc/hosts* file.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ "edlimerkaj" ];

Thank you so much for your review. I have added myself to the maintainers list and made the suggested change.
