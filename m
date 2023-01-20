From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:45:01 +0000
Message-ID: <211615.rc1083142439@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082830543@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082830543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083142439
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,71 @@
> [...]
> +    description = "Legacy support library for PPD files";
> +    homepage = "https://github.com/OpenPrinting/libppd";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ tmarkus ];
> +    platforms = platforms.unix;
> +  };
> +}
> +

resolved in rebased commits
