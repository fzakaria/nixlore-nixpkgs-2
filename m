From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Fri, 30 Jun 2023 23:19:52 +0000
Message-ID: <240808.rc1248335350@nixpkgs.nixlore.dev>
In-Reply-To: <240808@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1248335350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/builder.sh b/pkgs/build-support/fetchpijul/builder.sh
> @@ -0,0 +1,10 @@
> [...]
> +
> +pijul clone \
> +  ${change:+--change "$change"} \
> +  ${state:+--state "$state"} \
> +  --channel "$channel" \
> +  "$url" "$out"
> +
> +rm -rf "$out/.pijul"

We don't need to fix anything else?
