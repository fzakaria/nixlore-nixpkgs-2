From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Sun, 24 Oct 2021 14:15:16 +0000
Message-ID: <141296.rc735125260@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124110@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r735125260
X-GitHub-Login: vs49688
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

I'd *really* rather not use the GitHub API for this. There's are few things that you can't get with it nicely, e.g. commit count
