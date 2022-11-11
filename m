From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.1
Date: Fri, 11 Nov 2022 01:51:57 +0000
Message-ID: <191973.rc1019762010@nixpkgs.nixlore.dev>
In-Reply-To: <191973.rc1018727164@nixpkgs.nixlore.dev>
References: <191973@nixpkgs.nixlore.dev> <191973.rc1018727164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191973#discussion_r1019762010
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/keydb/default.nix b/pkgs/servers/nosql/keydb/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    systemd
> +    openssl
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "USE_SYSTEMD=yes"
> +    "BUILD_TLS=yes"

Why is that a desirable feature? Those libraries will be on the system anyways.
