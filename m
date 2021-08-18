From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: add update script
Date: Wed, 18 Aug 2021 20:20:47 +0000
Message-ID: <134538.rc691575493@nixpkgs.nixlore.dev>
In-Reply-To: <134538.rc691359629@nixpkgs.nixlore.dev>
References: <134538@nixpkgs.nixlore.dev> <134538.rc691359629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134538#discussion_r691575493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh
> @@ -0,0 +1,28 @@
> [...]
> +
> +echo "matrix-appservice-irc: $CURRENT_VERSION -> $TARGET_VERSION"
> +
> +cat << EOF > package.json
> +[
> +    {"matrix-appservice-irc": "git+https://github.com/matrix-org/matrix-appservice-irc.git#$TARGET_VERSION" }
> +]
> +EOF

I think we can be pretty sure that TARGET_VERSION is some valid ansi string.
