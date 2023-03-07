From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 18:53:52 +0000
Message-ID: <219166.rc1128402382@nixpkgs.nixlore.dev>
In-Reply-To: <219166.rc1127267083@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.rc1127267083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1128402382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -102,15 +102,32 @@
> [...]
> +, kxmlgui ? null
> +, phonon ? null
> +, qtdeclarative ? null
> +, qtquickcontrols ? null
> +, qtsvg ? null
> +, qttools ? null
> +, solid ? null
> +, sonnet ? null

And without the `? null` the expression will not evaluate.
