From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamesdsp: init at 2.3
Date: Mon, 07 Feb 2022 13:57:39 +0000
Message-ID: <154158.rc800680345@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158#discussion_r800680345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/0002-src.pro-added-PREFIX-config-var.patch b/pkgs/applications/audio/jamesdsp/0002-src.pro-added-PREFIX-config-var.patch
> @@ -0,0 +1,55 @@
> +From 003c9e9fc426f83e269aed6e05be3ed55273931a Mon Sep 17 00:00:00 2001

You can now use `fetchpatch` with `https://github.com/Audio4Linux/JDSP4Linux/commit/003c9e9fc426f83e269aed6e05be3ed55273931a.patch`
