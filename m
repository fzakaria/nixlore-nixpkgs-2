From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnifalcon: init at 1.1
Date: Sun, 16 Aug 2020 03:06:19 +0000
Message-ID: <95355.rc471058289@nixpkgs.nixlore.dev>
In-Reply-To: <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
References: <95355@nixpkgs.nixlore.dev> <95355.patch.885b4d95edbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95355#discussion_r471058289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnifalcon/default.nix b/pkgs/development/libraries/libnifalcon/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "1gp2cf56rlnlw785vl90w6scpknajw2mdny26yqlx5yl277x9b9s";
> +  };
> +
> +  buildInputs = [ cmake libusb1 doxygen pkgconfig expat ];
> +  outputs = [ "out" "dev" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://qdot.github.com/libnifalcon/";

Link does not seem to work.
