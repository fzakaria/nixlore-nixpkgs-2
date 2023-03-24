From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Fri, 24 Mar 2023 19:57:23 +0000
Message-ID: <222939.rc1148002663@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148002663
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/test-build.sh b/pkgs/servers/draupnir/test-build.sh
> @@ -0,0 +1,20 @@
> [...]
> +if [ ! -z "$INSTALL" ]; then
> +  nix-env -e draupnir
> +  nix-env -f . -iA draupnir
> +fi
> +
> +if [ ! -z "$RUN" ]; then
> +  draupnir
> +fi

Adding a trailing newline would be helpful to make this a well-formed UNIX text file (which requires that each line of text be terminated with a newline, as opposed to merely using newlines to delimit lines).
