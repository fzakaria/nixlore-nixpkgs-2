From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sun, 07 May 2023 18:43:17 +0000
Message-ID: <211615.rc1186897244@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c3998e13d06b@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c3998e13d06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1186897244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl-retrofit/default.nix b/pkgs/applications/printing/pappl-retrofit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cups
> +    pappl
> +    libcupsfilters
> +    libppd
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/var

Could you add a comment why is this done?
