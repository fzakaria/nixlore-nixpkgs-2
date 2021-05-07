From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Fri, 07 May 2021 20:45:39 +0000
Message-ID: <121058.rc628509050@nixpkgs.nixlore.dev>
In-Reply-To: <121058.rc628025723@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev> <121058.rc628025723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r628509050
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix b/pkgs/tools/networking/p2p/libtorrent-jesec/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "libtorrent";
> +    rev = "v${version}";
> +    sha256 = "sha256-Eh5pMkSe9uO0dPRWDg2BbbRxxuvX9FM2/OReq/61ojc=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ openssl zlib ];
> +

I'm not sure either, I tried a few other things with no luck.

@jesec Do you happen to have any idea why the libtorrent test binary would be failing to load the libtorrent shared object?
