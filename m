From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbt-core: init at 1.4.4
Date: Sun, 02 Jul 2023 04:44:25 +0000
Message-ID: <220305.rc1249207251@nixpkgs.nixlore.dev>
In-Reply-To: <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
References: <220305@nixpkgs.nixlore.dev> <220305.patch.75d6051294ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220305#discussion_r1249207251
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dbt/default.nix b/pkgs/development/tools/dbt/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +    logbook
> +    minimal-snowplow-tracker
> +    dbt-extractor
> +    pathspec
> +    click
> +    packaging
> +    colorama
> +    betterproto

The current latest released version is now 1.5.2, and [in 1.5.0](https://github.com/dbt-labs/dbt-core/releases/tag/v1.5.0) `betterproto` was removed in favor of `protobuf`.
