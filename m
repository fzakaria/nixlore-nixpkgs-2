From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Fri, 26 Aug 2022 08:33:13 +0000
Message-ID: <187620.rc955798638@nixpkgs.nixlore.dev>
In-Reply-To: <187620.rc955416875@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.rc955416875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955798638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -30,22 +30,69 @@ let
> [...]
> +      #!/bin/sh
> +      # Parts of this file are extracted from:
> +      #   - kde-workspace (kdm/kfrontend/genkdmconf.c)
> +      #     Copyright (C) 2001-2005 Oswald Buddenhagen <ossi@kde.org>
> +      #   - sddm (data/scripts/Xsession)
> +      #     Copyright (C) 2016 Pier Luigi Fiorini <pierluigi.fiorini@gmail.com>
> +
> +      echo $SHELL > /tmp/shell

Woops, that was for a local test. Gonna remove it.
