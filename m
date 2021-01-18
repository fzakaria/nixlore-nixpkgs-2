From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melpaPackages.telega: Fix build
Date: Mon, 18 Jan 2021 09:36:41 +0000
Message-ID: <109630.rc559429895@nixpkgs.nixlore.dev>
In-Reply-To: <109630.rc559183313@nixpkgs.nixlore.dev>
References: <109630@nixpkgs.nixlore.dev> <109630.rc559183313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109630#discussion_r559429895
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -341,6 +341,7 @@ let
>          # Telega has a server portion for it's network protocol
>          telega = super.telega.overrideAttrs (old: {
>            buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
> +          nativeBuildInputs = [ external.pkgconfig ];

Thank you for explanation, fixed
