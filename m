From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ent-go: init 0.10.0
Date: Thu, 03 Feb 2022 20:55:56 +0000
Message-ID: <157728.rc798961255@nixpkgs.nixlore.dev>
In-Reply-To: <157728.patch.1d6ec90cf631@nixpkgs.nixlore.dev>
References: <157728@nixpkgs.nixlore.dev> <157728.patch.1d6ec90cf631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157728#discussion_r798961255
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ent/default.nix b/pkgs/development/tools/ent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "ent";
> +    rev = "v${version}";
> +    sha256 = "sha256-TG08GRo1gNxC5iHt/Md5WVWaEQ1m2mUDGqpuxw8Pavg=";
> +  };
> +
> +  vendorSha256 = "sha256-dK1C59Euj15nyHber19qop0Vr5R/u8Ne6S7sN25HQ9E=";
> +
> +  subPackages = [ "cmd/ent/" ];

```suggestion
  subPackages = [ "cmd/ent" ];
```
