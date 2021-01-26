From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 26 Jan 2021 13:32:49 +0000
Message-ID: <110837.rc564511482@nixpkgs.nixlore.dev>
In-Reply-To: <110837@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r564511482
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/nightly.nix b/pkgs/applications/editors/neovim/nightly.nix
> @@ -0,0 +1,143 @@
> [...]
> +      homepage    = "https://www.neovim.io";
> +      # "Contributions committed before b17d96 by authors who did not sign the
> +      # Contributor License Agreement (CLA) remain under the Vim license.
> +      # Contributions committed after b17d96 are licensed under Apache 2.0 unless
> +      # those contributions were copied from Vim (identified in the commit logs
> +      # by the vim-patch token). See LICENSE for details."
> +      license = with licenses; [ asl20 vim ];
> +      maintainers = with maintainers; [ rvolosatovs ];

Set myself as the only maintainer here, as it seems that I'm the only one interested in maintaining the nightly
