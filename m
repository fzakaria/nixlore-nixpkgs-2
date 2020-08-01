From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sat, 01 Aug 2020 07:44:47 +0000
Message-ID: <89192.rc463935764@nixpkgs.nixlore.dev>
In-Reply-To: <89192.rc463686791@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.rc463686791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r463935764
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    file
> +    libtool

You're right - that must've been a leftover from before I found out about `autoreconfHook` (and was still pulling in autoconf separately.

Amended (and double-checked that pkg-config is still actually needed)
