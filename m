From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvq: init at 1.17.11
Date: Sun, 29 Jan 2023 00:22:42 +0000
Message-ID: <212722.rc1089837821@nixpkgs.nixlore.dev>
In-Reply-To: <212722.patch.3432428bf71f@nixpkgs.nixlore.dev>
References: <212722@nixpkgs.nixlore.dev> <212722.patch.3432428bf71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212722#discussion_r1089837821
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/csvq/default.nix b/pkgs/development/tools/csvq/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "csvq";
> +  version = "1.17.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "mithrandie";
> +    repo = "csvq";
> +    rev = "v${version}";
> +    sha256 = "sha256-cH4uUi/QhOxf9aXh3wRozSKPTd13PnxydKFoG32MIxM=";

I get a mismatch, I'm guessing this was not updated after the 1.17.1 -> 1.17.11 update.
