From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Fri, 19 May 2023 20:28:05 +0000
Message-ID: <220057.rc1199344010@nixpkgs.nixlore.dev>
In-Reply-To: <220057.rc1199181091@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev> <220057.rc1199181091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#discussion_r1199344010
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mcap/mcap-cli/default.nix b/pkgs/development/tools/mcap/mcap-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  sourceRoot = "source/go/cli/mcap";
> +
> +  vendorHash = "sha256-3TSwOgTIaBg5U8UdQ74LmsS8gS05Yw02JjfaIN9fKQQ=";
> +
> +  GOWORK = "off";
> +
> +  # tests are currently failing because the test mcap files are in another directory in the repo

It looks like this test is actually just broken in upstream mcap:

https://github.com/foxglove/mcap/issues/895
