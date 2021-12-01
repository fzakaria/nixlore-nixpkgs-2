From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafkactl: init at 1.23.1
Date: Wed, 01 Dec 2021 17:23:25 +0000
Message-ID: <148041.rc760405689@nixpkgs.nixlore.dev>
In-Reply-To: <148041.patch.2b936d9a0025@nixpkgs.nixlore.dev>
References: <148041@nixpkgs.nixlore.dev> <148041.patch.2b936d9a0025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148041#discussion_r760405689
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkactl/default.nix b/pkgs/development/tools/kafkactl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "1552xmk00346jz6b6rx6bi2s18kmgjnj6n5m7dnz7fbd99cfai6s";
> +    };
> +
> +    goPackagePath = "github.com/${owner}/${pname}";
> +
> +    goDeps = ./deps.nix;

Using `buildGoModule` we don't need these lines.
