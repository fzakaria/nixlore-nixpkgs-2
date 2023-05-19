From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Fri, 19 May 2023 23:11:56 +0000
Message-ID: <220057.rc1199490765@nixpkgs.nixlore.dev>
In-Reply-To: <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.patch.e684920f0d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1199490765
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  sourceRoot = "mcap/go/cli/mcap";
> +
> +  vendorHash = "sha256-3TSwOgTIaBg5U8UdQ74LmsS8gS05Yw02JjfaIN9fKQQ=";
> +
> +  GOWORK = "off";
> +
> +  # Tests in upstream mcap cli are currently failing:
> +  # https://github.com/foxglove/mcap/issues/895

If you've got the tests to work, this comment can probably be removed?
