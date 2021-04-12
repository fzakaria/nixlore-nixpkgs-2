From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 09:05:59 +0000
Message-ID: <119132.rc611454255@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611201055@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611201055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611454255
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/cldrLocales.nix b/pkgs/servers/mobilizon/cldrLocales.nix
> @@ -0,0 +1,33 @@
> +# It may be useful in the future to expose it outside of the Mobilizon package
> +
> +{ stdenv, lib, fetchFromGitHub }:

Why remove the comment? It seems useful to me
