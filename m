From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.14.0-gffcfb63
Date: Thu, 25 Feb 2021 08:26:52 +0000
Message-ID: <114238.rc582632224@nixpkgs.nixlore.dev>
In-Reply-To: <114238.rc582618705@nixpkgs.nixlore.dev>
References: <114238@nixpkgs.nixlore.dev> <114238.rc582618705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114238#discussion_r582632224
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    url = "https://raw.githubusercontent.com/riboseinc/cmake-versioning/c78a0be/version.cmake";
> +    sha256 = "09ghbxyf6kr75857a3v9zql5j1zxnw1fkbndwsyrc1k9qmg24824";
> +  };
> +  rev = "ffcfb6319ffd5dfe0146bc119a3c8eb994c132a2";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "rnp";
> +  version = "v0.14.0-1-g${builtins.substring 0 7 rev}+${toString SOURCE_DATE_EPOCH}";

Please see below.
