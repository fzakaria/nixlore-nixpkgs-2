From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: avoid crash
Date: Sun, 22 Jan 2023 14:11:55 +0000
Message-ID: <212116.rc1083461270@nixpkgs.nixlore.dev>
In-Reply-To: <212116.patch.2c671c085971@nixpkgs.nixlore.dev>
References: <212116@nixpkgs.nixlore.dev> <212116.patch.2c671c085971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212116#discussion_r1083461270
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -18,6 +19,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-gZNXY07+0epc9E7AGyTT0/iFL+yLQkmSXcxWZ8VON2w=";
>    };
>  
> +  # workaround for captive-browser crash
> +  # https://github.com/NixOS/nixpkgs/issues/199200

I will link the upstream PR instead shortly
