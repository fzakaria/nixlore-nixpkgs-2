From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 19:32:41 +0000
Message-ID: <198678.rc1008915296@nixpkgs.nixlore.dev>
In-Reply-To: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev> <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#discussion_r1008915296
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "The most efficient implementation of IPFS on any planet";
> +    homepage = "https://github.com/n0-computer/iroh";
> +    changelog = "https://github.com/n0-computer/iroh/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ _0x4A6F ];

Feel free to add me here, too :-)
