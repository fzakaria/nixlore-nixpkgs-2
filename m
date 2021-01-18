From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.6.0-git
Date: Mon, 18 Jan 2021 19:14:05 +0000
Message-ID: <106576.rc559756659@nixpkgs.nixlore.dev>
In-Reply-To: <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
References: <106576@nixpkgs.nixlore.dev> <106576.patch.624acc829daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106576#discussion_r559756659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    #rev = "v${version}";
> +    rev = "e3b5a55eba51aaab1473abf4c2a40975ddd1e9fa";
> +    sha256 = "1nfq2yy21chldkg79r9nnb8n7g9fma6c9fnfy7yqgsl6y7iffxqw";
> +  };
> +
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
