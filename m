From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: init at 1.0.0-alpha.26.0.13
Date: Fri, 05 Nov 2021 18:48:38 +0000
Message-ID: <144547.rc743903985@nixpkgs.nixlore.dev>
In-Reply-To: <144547.rc743230079@nixpkgs.nixlore.dev>
References: <144547@nixpkgs.nixlore.dev> <144547.rc743230079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144547#discussion_r743903985
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +let
> +  pname = "zrythm";
> +  version = "1.0.0-alpha.26.0.13";
> +in
> +stdenv.mkDerivation {
> +  inherit pname;
> +  inherit version;

Is there a reason that this is preferred? It seems like they're equivalent, and I've seen `rec` referred to as an anti-pattern (i.e. https://nix.dev/anti-patterns/language#rec-expression)
I'm happy to change it though.
