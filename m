From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-dav: 0.20.0 -> 0.30.6
Date: Tue, 01 Dec 2020 00:42:34 +0000
Message-ID: <105519.rc532997561@nixpkgs.nixlore.dev>
In-Reply-To: <105519.patch.231ca64ed9d1@nixpkgs.nixlore.dev>
References: <105519@nixpkgs.nixlore.dev> <105519.patch.231ca64ed9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105519#discussion_r532997561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -2,31 +2,27 @@
> [...]
> -    sha256 = "1q8h89hqi4kxphn1g5nbcia0haz5k57is9rycwaabm55mj9s9fah";
> +    sha256 = "0cjz4p3a750fwvrxbzwda0sidw7nscahvppdshbsx49i6qrczpbg";
>    };
>  
>    postPatch = ''
> -    substituteInPlace setup.py --replace "Radicale==" "Radicale>="
> +    substituteInPlace setup.py
>    '';

Remove this entire block if it is not needed.
