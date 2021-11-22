From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pktd: init at 1.4.0, packetcrytp: init at 0.4.4
Date: Mon, 22 Nov 2021 15:19:39 +0000
Message-ID: <142653.rc754378428@nixpkgs.nixlore.dev>
In-Reply-To: <142653.patch.c3c907cd333e@nixpkgs.nixlore.dev>
References: <142653@nixpkgs.nixlore.dev> <142653.patch.c3c907cd333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142653#discussion_r754378428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/pktd/default.nix b/pkgs/applications/blockchains/pktd/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  pname = "pktd";
> +  version = "1.4.0";
> +
> +  # goPackagePath = "github.com/jpmorganchase/quorum";
> +

```suggestion
```
