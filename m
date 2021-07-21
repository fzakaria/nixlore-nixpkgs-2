From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Wed, 21 Jul 2021 11:10:59 +0000
Message-ID: <130248.rc673879650@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc671248473@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc671248473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r673879650
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
> -stdenv.mkDerivation rec {
> +      rake ${args}
> +
> +      runHook post${name}
> +    '';
> +
> +in
> +mkDerivation rec {

We absolutely should be able to build qt applications on darwin this way. Does the v56 gui work on darwin?
