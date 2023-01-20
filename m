From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:05:20 +0000
Message-ID: <211615.rc1082836516@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082836516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,102 @@
> [...]
> +    homepage = "https://github.com/OpenPrinting/libcupsfilters";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ tmarkus ];
> +    platforms = platforms.unix;
> +  };
> +}
> +
> +

nit: same here with the final new lines
