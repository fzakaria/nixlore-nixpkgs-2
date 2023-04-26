From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-client: init at 18.2.7
Date: Wed, 26 Apr 2023 18:37:18 +0000
Message-ID: <226898.rc1178256991@nixpkgs.nixlore.dev>
In-Reply-To: <226898.rc1178250045@nixpkgs.nixlore.dev>
References: <226898@nixpkgs.nixlore.dev> <226898.rc1178250045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226898#discussion_r1178256991
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-client/default.nix b/pkgs/tools/misc/cinc-client/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  inherit ruby;
> +
> +  exes = ["cinc-client"];
> +
> +  passthru.updateScript = bundlerUpdateScript "chef-bin";
> +
> +  meta = with lib; {
> +    description = "Cinc Client is the community build of the Chef infra client";

We are. That is a different PR. The difference is licensing. This is effectively a fork, like MyDQL -> MariaDB.
