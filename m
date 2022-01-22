From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Sat, 22 Jan 2022 22:58:54 +0000
Message-ID: <153228.rc790193350@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc786601689@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc786601689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r790193350
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # $lazbuild components/lclextensions/lclextensions_package_doublecmd.lpk  # doesn't seem to be necessary?
> +    $lazbuild components/multithreadprocs/multithreadprocslaz.lpk
> +    $lazbuild components/synunihighlighter/synuni.lpk
> +    $lazbuild components/viewer/viewerpackage.lpk
> +    # $lazbuild components/virtualtreeview/virtualtreeview_package_doublecmd.lpk  # doesn't seem to be necessary?
> +
> +    # this will replace cmdbox in the next release
> +    # $lazbuild components/virtualterminal/virtualterminal.lpk

applied in fe0fe8d6b0ebe88ed7bff6309c3b786592a9d2bd
