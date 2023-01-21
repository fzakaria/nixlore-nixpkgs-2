From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 00:11:26 +0000
Message-ID: <211615.rc1083150018@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082844375@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082844375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083150018
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/braille-printer-app/default.nix b/pkgs/applications/printing/braille-printer-app/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    liblouis
> +  ];
> +
> +  postConfigure =
> +    ''
> +      # Patch shebangs of generated build scripts
> +      patchShebangs filter
> +    '';

resolved in fixup commits (to be rebased, pending successful ofborg build)
