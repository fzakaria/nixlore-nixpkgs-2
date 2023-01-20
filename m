From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:50:28 +0000
Message-ID: <211615.rc1083143973@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082842648@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082842648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083143973
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/ps-printer-app/default.nix b/pkgs/applications/printing/ps-printer-app/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pappl
> +    pappl-retrofit
> +    libppd
> +    libcupsfilters
> +    systemd
> +  ];
> +
> +  installFlags = [ "prefix=${placeholder "out"}" "localstatedir=state" "unitdir=${placeholder "out"}/lib/systemd/system" ];

resolved in rebased commits
