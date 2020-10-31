From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init libdatrie, libthai, ibus-engines.libthai; build pango with libthai
Date: Sat, 31 Oct 2020 20:21:34 +0000
Message-ID: <102122.rc515535450@nixpkgs.nixlore.dev>
In-Reply-To: <102122.patch.0b884cec25bd@nixpkgs.nixlore.dev>
References: <102122@nixpkgs.nixlore.dev> <102122.patch.0b884cec25bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102122#discussion_r515535450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.1.4";
> +
> +  src = fetchurl {
> +    url = "https://linux.thai.net/pub/ThaiLinux/software/libthai/ibus-libthai-${version}.tar.xz";
> +    sha256 = "0iam7308rxkx2xwaabc5wyj7vrxgd4cr95pvwrkm8fr9gh2xnwgv";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];

Why is `makeWrapper` here and in the other expressions?
