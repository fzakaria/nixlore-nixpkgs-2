From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: 1.88.0 -> 1.97.1
Date: Wed, 13 Sep 2023 03:15:31 +0000
Message-ID: <254853.rc1323882406@nixpkgs.nixlore.dev>
In-Reply-To: <254853.rc1323833041@nixpkgs.nixlore.dev>
References: <254853@nixpkgs.nixlore.dev> <254853.rc1323833041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254853#discussion_r1323882406
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
> @@ -9,16 +9,16 @@
> [...]
>      repo = "cli";
>      rev = "v${version}";
> -    hash = "sha256-OgeKr0xSWp83Ri3WBNsY3TL6tAWsMtsEdD6KeKdPdCw=";
> +    hash = "sha256-k1/6QAxQ3h5xG+2VBc/PillddYhrvsQrtJK5tXrb0sQ=";
>    };
>  
> -  vendorSha256 = "sha256-efcgpxvhHe6KtNfNYYc5fYv93fJPf63V39d+5AcCvPQ=";
> +  vendorSha256 = "sha256-oEIRmkOCHIvIQJX7GQVJD/aURoEJ7V/LJFEg+oltWEY=";

https://github.com/ryantm/nixpkgs-update/issues/295#issuecomment-1069124567

Mentions that not every fetcher supported hash in 2022 so the update script kept whichever was used in the derivation. Could have changed since then.
