From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Thu, 04 May 2023 19:47:59 +0000
Message-ID: <220057.rc1185449109@nixpkgs.nixlore.dev>
In-Reply-To: <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1185449109
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = "sha256-3TSwOgTIaBg5U8UdQ74LmsS8gS05Yw02JjfaIN9fKQQ=";
> +
> +  # tests are currently failing because the test mcap files are in another directory in the repo
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "MCAP CLI";

Could this be more descriptive? It doesn't really help somebody understand what this package does.
