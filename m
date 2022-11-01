From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Tue, 01 Nov 2022 06:37:07 +0000
Message-ID: <133537.rc1010113615@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc996815513@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc996815513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1010113615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-ppds/foomatic-ppdfiles.pl b/pkgs/misc/cups/drivers/foomatic-db-ppds/foomatic-ppdfiles.pl
> @@ -0,0 +1,82 @@
> [...]
> +
> +
> +# The package `foomatic-db-engine` contains a
> +# Perl script `foomatic-ppdfile` that can also
> +# be used to extract ppd files from the database.
> +# However, that script only produces one ppd file per call,
> +# but it needs to process the complete database to do so.
> +# To accelerate the process (about two orders of magnitude),

The current packages' structure is great, I'm glad you switched to `foomatic-compiledb`. Thanks for the effort!
