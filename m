From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 00:00:18 +0000
Message-ID: <211615.rc1083146796@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082851761@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082851761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083146796
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/cups-browsed/default.nix b/pkgs/applications/printing/cups-browsed/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [
> +    cups
> +    glib
> +    libppd
> +    libcupsfilters
> +  ] ++ lib.optionals withAvahi [ avahi ] ++ lib.optionals withLDAP [ openldap ];

resolved in rebased commits
