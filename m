From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfchain: init at 0.4.4.2
Date: Sat, 24 Jul 2021 18:57:49 +0000
Message-ID: <131293.rc676033135@nixpkgs.nixlore.dev>
In-Reply-To: <131293.rc676011413@nixpkgs.nixlore.dev>
References: <131293@nixpkgs.nixlore.dev> <131293.rc676011413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131293#discussion_r676033135
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pdfchain/default.nix b/pkgs/tools/typesetting/pdfchain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    gtkmm3 pdftk glib
> +  ];
> +
> +  patches = [
> +    ./pdfchain-fix-crash-on-startup.patch
> +    ./pdfchain-fix-desktop-file.patch
> +    ./pdfchain-fix-spelling.patch

Will do
