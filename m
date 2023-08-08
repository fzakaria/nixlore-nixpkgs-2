From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmesh: init at 0.1.2
Date: Tue, 08 Aug 2023 14:29:20 +0000
Message-ID: <247646.rc1287211562@nixpkgs.nixlore.dev>
In-Reply-To: <247646.patch.1b264042f1ff@nixpkgs.nixlore.dev>
References: <247646@nixpkgs.nixlore.dev> <247646.patch.1b264042f1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247646#discussion_r1287211562
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webmesh/default.nix b/pkgs/servers/webmesh/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "webmeshproj";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-S7kenBrnhM8V0TdbRe+CJP2XGHG/dZbfGVwdRurPeP8=";
> +  };
> +
> +  vendorSha256 = "sha256-LBd5IrNFGkEhz+joDv6juL7WuoFyoqCXnmEHFB1K6Nc=";

```suggestion
  vendorHash = "sha256-LBd5IrNFGkEhz+joDv6juL7WuoFyoqCXnmEHFB1K6Nc=";
```
