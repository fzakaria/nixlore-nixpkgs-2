From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.colord: enable the daemon
Date: Wed, 24 Aug 2022 06:47:54 +0000
Message-ID: <187121.rc953411344@nixpkgs.nixlore.dev>
In-Reply-To: <187121.rc950776291@nixpkgs.nixlore.dev>
References: <187121@nixpkgs.nixlore.dev> <187121.rc950776291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187121#discussion_r953411344
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -26,7 +26,7 @@
>  , docbook_xml_dtd_412
>  , gtk-doc
>  , libxslt
> -, enableDaemon ? !stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isStatic
> +, enableDaemon ? true

We could, but it's not hurting anything to leave it in, and it would be useful for e.g. closure size reduction.
