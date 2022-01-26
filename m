From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trse: init at 0.13.337
Date: Wed, 26 Jan 2022 15:57:24 +0000
Message-ID: <156846.rc792787908@nixpkgs.nixlore.dev>
In-Reply-To: <156846.rc792674145@nixpkgs.nixlore.dev>
References: <156846@nixpkgs.nixlore.dev> <156846.rc792674145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156846#discussion_r792787908
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/trse/default.nix b/pkgs/applications/editors/trse/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "trse";
> +  version = "0.13.337";
> +
> +  src = fetchFromGitHub {
> +    owner = "leuat";
> +    repo = "TRSE";
> +    rev = "a06ab438db51e31eedf1c9329316672783e7b9e8";

As far as I can tell, they're reusing the `nightly` tag and release daily/nightly. So i figured it was better to pin it. But maybe not?
