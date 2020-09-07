From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-mac: json support
Date: Mon, 07 Sep 2020 16:32:46 +0000
Message-ID: <97343.rc484516027@nixpkgs.nixlore.dev>
In-Reply-To: <97343.patch.300df2e2f59d@nixpkgs.nixlore.dev>
References: <97343@nixpkgs.nixlore.dev> <97343.patch.300df2e2f59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97343#discussion_r484516027
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
>      "--with-gnutls=yes"
>      "--with-mac"
>      "--with-modules"
> +    "--with-json"

This isn't need if jansson is in buildInputs.
