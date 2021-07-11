From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilo: init at 24.2
Date: Sun, 11 Jul 2021 18:28:37 +0000
Message-ID: <129872.rc667518953@nixpkgs.nixlore.dev>
In-Reply-To: <129872.rc667483253@nixpkgs.nixlore.dev>
References: <129872@nixpkgs.nixlore.dev> <129872.rc667483253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129872#discussion_r667518953
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lilo/default.nix b/pkgs/tools/misc/lilo/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "lilo";
> +  version = "24.2";
> +  src = fetchurl {
> +    url = "https://www.joonet.de/lilo/ftp/sources/${pname}-${version}.tar.gz";
> +    hash = "sha256-4VjxneRWDJNevgUHwht5v/F2GLkjDYB2/oxf/5/b1bE=";
> +  };
> +  nativeBuildInputs = [ dev86 sharutils ];
> +  DESTDIR = builtins.placeholder "out";

Applied.
