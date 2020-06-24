From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 2.1.2 -> 3.1.0-canary.4
Date: Wed, 24 Jun 2020 21:04:41 +0000
Message-ID: <91153.rc445171116@nixpkgs.nixlore.dev>
In-Reply-To: <91153.patch.50a5e80d8368@nixpkgs.nixlore.dev>
References: <91153@nixpkgs.nixlore.dev> <91153.patch.50a5e80d8368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91153#discussion_r445171116
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyper/default.nix b/pkgs/applications/misc/hyper/default.nix
> @@ -1,40 +1,46 @@
> [...]
> -  version = "2.1.2";
>    pname = "hyper";
> +  version = "3.1.0-canary.4";
> +
>    src = fetchurl {
> -    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";
> -    sha256 = "1n4qlbk7q9zkhhg72mdks95g15xgyrc6ixf882ghvrqghd4zxplm";
> +    url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";

:memo: Note to self: Vercel (formerly ZEIT)
