From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Sat, 02 Oct 2021 20:43:22 +0000
Message-ID: <125156.rc720726869@nixpkgs.nixlore.dev>
In-Reply-To: <125156.rc669255910@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.rc669255910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r720726869
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
> @@ -0,0 +1 @@
> +WGET_ARGS=( http://download.kde.org/stable/plasma-mobile/21.05 -A '*.tar.xz' )

I made the same observations at the time. But I did not investigate more deeply. I guessed vaguely it might be following the link to the parent directory, but I don't get why it wouldn't download 21.05 with the 21.06.
