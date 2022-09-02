From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngtcp2-gnutls: init at 0.7.0 and use in knot-dns
Date: Fri, 02 Sep 2022 10:01:32 +0000
Message-ID: <188383.rc961513004@nixpkgs.nixlore.dev>
In-Reply-To: <188383.rc956786830@nixpkgs.nixlore.dev>
References: <188383@nixpkgs.nixlore.dev> <188383.rc956786830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188383#discussion_r961513004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/gnutls.nix b/pkgs/development/libraries/ngtcp2/gnutls.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +}
> +
> +/*
> +  Why split from ./default.nix?
> +
> +  ngtcp2 libs contain helpers to plug into various crypto libs (gnutls, patched openssl, ...).
> +  Building multiple of them while keeping closures separable would be relatively complicated.

"blowup" according to the comment it is not even 1MB, or am I missing something? Are the new deps bigger?
