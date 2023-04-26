From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-client: init at 18.2.7
Date: Wed, 26 Apr 2023 19:14:38 +0000
Message-ID: <226898.rc1178291148@nixpkgs.nixlore.dev>
In-Reply-To: <226898.rc1178249816@nixpkgs.nixlore.dev>
References: <226898@nixpkgs.nixlore.dev> <226898.rc1178249816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226898#discussion_r1178291148
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-client/default.nix b/pkgs/tools/misc/cinc-client/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, ruby, bundlerApp, bundlerUpdateScript }:
> +
> +bundlerApp {
> +  pname = "chef-bin";

The gem for cinc-client is called chef-bin upstream, so the evaluation fails with it set in that manner. I don't know if there is an easy way to fix this.
