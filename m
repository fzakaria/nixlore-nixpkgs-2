From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-17_x: fix darwin build by backporting an upstream patch
Date: Thu, 09 Dec 2021 16:51:27 +0000
Message-ID: <149556.rc765975914@nixpkgs.nixlore.dev>
In-Reply-To: <149556.rc765242861@nixpkgs.nixlore.dev>
References: <149556@nixpkgs.nixlore.dev> <149556.rc765242861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149556#discussion_r765975914
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v17.nix b/pkgs/development/web/nodejs/v17.nix
> @@ -9,5 +9,5 @@ buildNodejs {
>    inherit enableNpm;
>    version = "17.1.0";
>    sha256 = "1iyazwpgv3pxqh7zz3s87qwrbahifrj9sj1a2vwhkc4jxcvkz03b";
> -  patches = [ ./disable-darwin-v8-system-instrumentation.patch ];
> +  patches = [ ./disable-darwin-v8-system-instrumentation.patch ./macos-shared-openssl-fix.patch ];

Sure, updated.
