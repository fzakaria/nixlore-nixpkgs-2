From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 08 May 2022 14:57:25 +0000
Message-ID: <171862.rc867503401@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488699@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r867503401
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    (curl.override { openssl = libressl; })
> +    expat
> +    icu60
> +    xercesc
> +    zlib
> +  ];
> +
> +  nativeBuildInputs = [ nix patchelf autoPatchelfHook makeWrapper unzip ];

Also, I've removed `patchelf`. This one had no issues.
