From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:54:50 +0000
Message-ID: <211615.rc1083145259@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082837475@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082837475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083145259
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,102 @@
> [...]
> +      # installed in the same prefix.)
> +      substituteInPlace config.h --replace ${cups.out}/share/cups/data $out/share/cups/data
> +    '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "support library for filter functions";

resolved in rebased commits
