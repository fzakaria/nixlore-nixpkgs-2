From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retry: init at 1.04
Date: Tue, 18 May 2021 15:08:06 +0000
Message-ID: <123413.rc634476292@nixpkgs.nixlore.dev>
In-Reply-To: <123413.rc634185101@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev> <123413.rc634185101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413#discussion_r634476292
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/retry/default.nix b/pkgs/tools/system/retry/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    buildConfigScript = ''
> +        libtoolize --force
> +        aclocal
> +        autoheader
> +        automake --add-missing
> +        autoconf
> +    '';

Replaced.
