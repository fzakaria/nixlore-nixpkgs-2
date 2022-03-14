From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 15:54:13 +0000
Message-ID: <164105.rc826112894@nixpkgs.nixlore.dev>
In-Reply-To: <164105.rc826083685@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.rc826083685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826112894
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/fix-paths.patch b/pkgs/tools/inputmethods/ibus/fix-paths.patch
> @@ -34,12 +38,16 @@
>   	fi
>   
>   EXTRA_DIST = \
> +diff --git a/setup/ibus-setup.in b/setup/ibus-setup.in

Oh, did not notice that. My editor does that when I save a file with a shebang 😅

Automake does the chmodding itself so it's probably not worth upstreaming
