From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Thu, 15 Apr 2021 17:49:08 +0000
Message-ID: <119454.rc614275360@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc613592454@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc613592454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r614275360
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.nix b/pkgs/applications/networking/instant-messengers/mikutter/update.nix
> @@ -0,0 +1,56 @@
> [...]
> +    # Get the path to the latest source. Note that we can't just pass the value
> +    # of mikutter.src directly because it'd be evaluated before we can run
> +    # updateScript.
> +    SRC="$(nix-build ../../../../.. --no-out-link -A mikutter.src)"
> +
> +    if [[ -d deps ]]; then
> +      rm -rf deps
> +    fi

Fixed.
