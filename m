From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kode-mono font added
Date: Thu, 01 Jun 2023 20:41:44 +0000
Message-ID: <234335.rc1213659199@nixpkgs.nixlore.dev>
In-Reply-To: <234335.patch.0977ab058d82@nixpkgs.nixlore.dev>
References: <234335@nixpkgs.nixlore.dev> <234335.patch.0977ab058d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234335#discussion_r1213659199
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kode-mono/default.nix b/pkgs/data/fonts/kode-mono/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "kode-mono";
> +  version = "1.016";
> +
> +  src = fetchzip {
> +    url = "https://github.com/isaozler/kode-mono/releases/download/${version}/kode-mono-fonts.zip";
> +    sha256 = "sha256-GATMXmyBc8XuQVpv5YLPiI0v8tu+8j01yMNADYB6QIo=";

I think you should replace `sha256` with `hash`.
