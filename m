From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Tue, 10 May 2022 01:17:58 +0000
Message-ID: <171862.rc868704303@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488699@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r868704303
X-GitHub-Login: numinit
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

It was probably redundant. The thinking was that the self-extracting could technically be nondeterministic.
