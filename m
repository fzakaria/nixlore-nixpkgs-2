From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: enable on darwin
Date: Tue, 25 Jul 2023 10:42:10 +0000
Message-ID: <245008.rc1273348086@nixpkgs.nixlore.dev>
In-Reply-To: <245008.patch.570b049c2ebf@nixpkgs.nixlore.dev>
References: <245008@nixpkgs.nixlore.dev> <245008.patch.570b049c2ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245008#discussion_r1273348086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/urh/default.nix b/pkgs/applications/radio/urh/default.nix
> @@ -33,7 +33,7 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://github.com/jopohl/urh";
>      description = "Universal Radio Hacker: investigate wireless protocols like a boss";
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

`unix` does not include Darwin and Linux only.

Change the commit description accordingly.
