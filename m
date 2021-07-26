From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Mon, 26 Jul 2021 14:36:40 +0000
Message-ID: <131103.rc676665145@nixpkgs.nixlore.dev>
In-Reply-To: <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r676665145
X-GitHub-Login: SuperSandro2000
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

Please comment why tests are disabled.
