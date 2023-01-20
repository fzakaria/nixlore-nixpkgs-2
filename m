From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:48:57 +0000
Message-ID: <211615.rc1083143547@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082837590@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082837590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083143547
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,102 @@
> [...]
> +      ''
> +    }
> +    '';
> +
> +  makeFlags = [ "CUPS_SERVERBIN=$(out)/lib/cups" "CUPS_DATADIR=$(out)/share/cups" "CUPS_SERVERROOT=$(out)/etc/cups" ];
> +
> +  postConfigure =
> +    ''

resolved in rebased commits
