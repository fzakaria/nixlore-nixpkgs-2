From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux: 1.3.1 -> 1.6.1
Date: Wed, 15 Mar 2023 16:53:52 +0000
Message-ID: <219322.rc1137442381@nixpkgs.nixlore.dev>
In-Reply-To: <219322.rc1137136058@nixpkgs.nixlore.dev>
References: <219322@nixpkgs.nixlore.dev> <219322.rc1137136058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219322#discussion_r1137442381
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -36,9 +23,24 @@ stdenv.mkDerivation rec {
> [...]
> +    libpsl
> +    libselinux
> +    libsepol
> +    libsysprof-capture
> +    libthai
> +    libxkbcommon
>      pcre
> +    pcre2

Because when excluded the package build complains about:
```
Package 'libpcre', required by 'libselinux', not found
```
