From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Wed, 06 Oct 2021 21:15:46 +0000
Message-ID: <125156.rc723681700@nixpkgs.nixlore.dev>
In-Reply-To: <125156.rc669255910@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.rc669255910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r723681700
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
> @@ -0,0 +1 @@
> +WGET_ARGS=( http://download.kde.org/stable/plasma-mobile/21.05 -A '*.tar.xz' )

Figured it out: it needs a trailing slash.

Some other fetch scripts don't because they are one subdirectory in, e.g. `https://download.kde.org/stable/release-service/21.08.1/src`.
