From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 2.9.1 -> 2.10.2
Date: Wed, 30 Nov 2022 11:23:13 +0000
Message-ID: <203731.rc1035848912@nixpkgs.nixlore.dev>
In-Reply-To: <203731.patch.fb8aaadfd7d9@nixpkgs.nixlore.dev>
References: <203731@nixpkgs.nixlore.dev> <203731.patch.fb8aaadfd7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203731#discussion_r1035848912
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -20,19 +20,22 @@
> [...]
>  , zstandard
>  , setuptools
> +, importlib-metadata
>  , git
>  , withPcap ? true, dpkt, dnslib
>  , withXclip ? stdenv.isLinux, xclip
> +, testers
> +, visidata

Is it better to do something with `let self = … ; in self`? This approach seems fragile w.r.t. overrides.
