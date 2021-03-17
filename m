From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Wed, 17 Mar 2021 22:30:18 +0000
Message-ID: <116067.rc596426459@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc593439195@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc593439195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r596426459
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      - can be easily invoked directly from shell prompt or script
> +      - does not use TCL, Perl, PHP, Python or anything else as an underlying language
> +      - is written entirely in C
> +      - has small and simple source code
> +      - can easily be ported to almost all UNIX-like systems
> +    '';
> +    maintainers = [ maintainers.djwf ];
> +    priority = 10;

Nope: it contains the binary "empty" that performs tasks similar to expect, but using a different interface. There's a really good example on the home page (http://empty.sourceforge.net) that shows examples using empty, TCL/Expect, Perl/expect module, and Python/Pexpect.
