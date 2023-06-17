From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfetch-rs: init at 2.7.0
Date: Sat, 17 Jun 2023 16:23:21 +0000
Message-ID: <237819.rc1233087666@nixpkgs.nixlore.dev>
In-Reply-To: <237819.patch.4424f3c9a03d@nixpkgs.nixlore.dev>
References: <237819@nixpkgs.nixlore.dev> <237819.patch.4424f3c9a03d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237819#discussion_r1233087666
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pfetch-rs/default.nix b/pkgs/tools/misc/pfetch-rs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "pfetch-rs";
> +  version = "2.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Gobidev";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0b5300g7q9f07pcr5vy42v6wgb8sk6glai3kb5pj7f9ilq87mmr8";

Use `hash` in place of `sha256` please.
