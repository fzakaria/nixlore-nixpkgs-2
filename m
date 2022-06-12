From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngpaste: init at 0.2.3
Date: Sun, 12 Jun 2022 01:47:13 +0000
Message-ID: <161288.rc895086936@nixpkgs.nixlore.dev>
In-Reply-To: <161288.r1003512380@nixpkgs.nixlore.dev>
References: <161288@nixpkgs.nixlore.dev> <161288.r1003512380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161288#discussion_r895086936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngpaste/default.nix b/pkgs/tools/graphics/pngpaste/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jcsalterego";
> +    repo = name;
> +    rev = version;
> +    sha256 = "uvajxSelk1Wfd5is5kmT2fzDShlufBgC0PDCeabEOSE=";
> +  };
> +
> +  buildInputs = with darwin.apple_sdk.frameworks; [ AppKit Cocoa ];

```suggestion
  buildInputs = [ AppKit Cocoa ];
```
