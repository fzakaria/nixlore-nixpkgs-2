From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 23:42:51 +0000
Message-ID: <211615.rc1103386619@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1103305281@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1103305281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103386619
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl-retrofit/default.nix b/pkgs/applications/printing/pappl-retrofit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    libcupsfilters
> +    libppd
> +  ];
> +
> +  postInstall =
> +    ''
> +      rm -rf $out/var
> +    '';

resolved in rebased commits
