From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Mon, 28 Jun 2021 01:19:10 +0000
Message-ID: <127736.rc659408226@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659026320@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659026320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659408226
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1,11 +1,12 @@
> +# shellcheck disable=SC2148

I've just added a commit that adds a link for the shellcheck disable in setup.sh
I don't want to go overboard on this yet, as I'm afraid this is going to get harder to merge.
I personally like having a link, it's much more outsider friendly.
