From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 19:21:00 +0000
Message-ID: <222939.rc1148626313@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148485086@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148485086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148626313
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/test-build.sh b/pkgs/servers/draupnir/test-build.sh
> @@ -0,0 +1,20 @@
> [...]
> +  nix-env -e draupnir
> +  nix-env -f . -iA draupnir
> +fi
> +
> +if [ ! -z "$RUN" ]; then
> +  draupnir
> +fi
> +

Yes this was intentional, even if not useful to nixpkgs maintainers
