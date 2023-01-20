From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 22:32:58 +0000
Message-ID: <211615.rc1083104725@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082853600@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082853600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083104725
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/cups-browsed/default.nix b/pkgs/applications/printing/cups-browsed/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, avahi
> +, withLDAP ? true
> +, openldap
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cups-browsed";
> +  version = "2.0b2";

Good catch, I also found some reverse instances where I specified a version but fetched the current master commit instead (oops). Not a big deal though as all releases are very recent.
