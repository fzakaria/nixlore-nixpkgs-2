From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkb-switch-i3: init at 1.8.1
Date: Sat, 26 Dec 2020 21:16:20 +0000
Message-ID: <107579.rc549032334@nixpkgs.nixlore.dev>
In-Reply-To: <107579.rc548891806@nixpkgs.nixlore.dev>
References: <107579@nixpkgs.nixlore.dev> <107579.rc548891806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107579#discussion_r549032334
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkb-switch-i3/default.nix b/pkgs/tools/X11/xkb-switch-i3/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xkb-switch-i3";
> +  version = "1.8.1";
> +
> +  src = fetchgit {

I've changed that, thx
