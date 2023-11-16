From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Thu, 16 Nov 2023 03:08:54 +0000
Message-ID: <259855.rc1395099577@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1379096683@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1379096683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1395099577
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      libXxf86vm
> +    ];
> +
> +  desktopItem = makeDesktopItem {
> +    categories = [ "Network" ];
> +    comment = "Your entire server infrastructure at your fingertips";
> +    desktopName = displayname;
> +    exec = "/opt/${pname}/cli/bin/xpipe open %U";

NixOS does not install anything on the root filesystem, but in /nix/store.
