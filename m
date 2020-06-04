From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 16:22:32 +0000
Message-ID: <89408.rc435386586@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc435029507@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc435029507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435386586
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +let
> +  pname = "libucl";
> +  version = "0.8.1";
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;

I've explicitly not used rec here, because I find that while it is convenient to use rec, it is more explicit to *know* which attributes are reused. What do you think?
