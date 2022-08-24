From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.colord: enable the daemon
Date: Wed, 24 Aug 2022 19:53:00 +0000
Message-ID: <187121.rc954243581@nixpkgs.nixlore.dev>
In-Reply-To: <187121.rc950776291@nixpkgs.nixlore.dev>
References: <187121@nixpkgs.nixlore.dev> <187121.rc950776291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187121#discussion_r954243581
X-GitHub-Login: SuperSandro2000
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

I am just a bit worried about it bit rotting
