From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added Telescope, a w3m-like gemini client
Date: Mon, 19 Jul 2021 15:42:25 +0000
Message-ID: <130630.rc672415365@nixpkgs.nixlore.dev>
In-Reply-To: <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
References: <130630@nixpkgs.nixlore.dev> <130630.patch.6671b113bd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130630#discussion_r672415365
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, libressl
> +, ncurses
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "telescope";
> +  version = "0.3";

Is there any reason we are not using `0.3.1`? Seems that just got released the other day, would be great if we could upgrade to that.
