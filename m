From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Mon, 26 Jul 2021 15:35:33 +0000
Message-ID: <131103.rc676718370@nixpkgs.nixlore.dev>
In-Reply-To: <131103.rc676665145@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.rc676665145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r676718370
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libxml2
> +    openssl
> +  ];
> +
> +  doCheck = false;

Done
