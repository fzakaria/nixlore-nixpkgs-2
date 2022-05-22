From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: init at 1.1.3
Date: Sun, 22 May 2022 10:54:31 +0000
Message-ID: <173709.rc878840214@nixpkgs.nixlore.dev>
In-Reply-To: <173709.patch.c9e173fe09e3@nixpkgs.nixlore.dev>
References: <173709@nixpkgs.nixlore.dev> <173709.patch.c9e173fe09e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173709#discussion_r878840214
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip3/default.nix b/pkgs/tools/compression/bzip3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = {
> +    description = "A better and stronger spiritual successor to BZip2";
> +    homepage = "https://github.com/kspalaiologos/bzip3";
> +    license = lib.licenses.lgpl3Plus;
> +    maintainers = with lib.maintainers; [ dotlambda ];

does not seem to compile on darwin, so might make sense to restrict `platforms`
