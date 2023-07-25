From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Tue, 25 Jul 2023 22:38:27 +0000
Message-ID: <221540.rc1274186050@nixpkgs.nixlore.dev>
In-Reply-To: <221540.rc1274156607@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.rc1274156607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1274186050
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,44 @@
> [...]
> +EOF
> +    exit 1
> +fi
> +DEST="$(mktemp -d)"
> +echo "drv files will be written to $DEST" 1>&2
> +IMPORT="$1"
> +TOPLEVEL_ATTR="$2"
> +ARGS="$3"

fc6d04f410d6
