From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsh: init at 0.4.2
Date: Sun, 31 Oct 2021 21:49:51 +0000
Message-ID: <143818.rc739880891@nixpkgs.nixlore.dev>
In-Reply-To: <143818.patch.00af64cee3a1@nixpkgs.nixlore.dev>
References: <143818@nixpkgs.nixlore.dev> <143818.patch.00af64cee3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143818#discussion_r739880891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nsh/default.nix b/pkgs/shells/nsh/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1479wv8h5l2b0cwp27vpybq50nyvszhjxmn76n2bz3fchr0lrcbp";
> +  };
> +
> +  cargoSha256 = "1kxjr4ymns95g6jz94107nqmd71m2xh8k19gcsy08650gjrn5cz3";
> +
> +  doCheck = false;

This should have a comment why tests are disabled.
