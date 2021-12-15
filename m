From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Wed, 15 Dec 2021 23:34:59 +0000
Message-ID: <150864.rc770117503@nixpkgs.nixlore.dev>
In-Reply-To: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r770117503
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [ cmake libmysofa zlib ];
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out .";
> +
> +  meta = {
> +    description =
> +      "Ambisonic encoding / decoding and binauralization library in C++";
> +    homepage = "https://github.com/videolabs/libspatialaudio";
> +    license = lib.licenses.lgpl21Plus;

Can you add yourself as a maintainer :thinking: ?
