From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Sun, 24 Oct 2021 15:46:51 +0000
Message-ID: <141296.rc735136495@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124110@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r735136495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/update.sh b/pkgs/misc/emulators/rpcs3/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    echo "ERROR: Not in the rpcs3 folder"
> +    exit 1
> +fi
> +
> +export TMPDIR=$(mktemp -d)
> +cd "$TMPDIR"
> +
> +# Can't use the GH API because rate limits, do it from the actual repo.

Why do we need the commit count?

Can we just set gitVersion to the commit hash? That would make everything a bit easier.
