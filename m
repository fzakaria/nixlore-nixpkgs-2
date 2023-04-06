From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Thu, 06 Apr 2023 09:53:43 +0000
Message-ID: <223712.rc1159565557@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1159565557
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/pyrosimple/default.nix b/pkgs/applications/networking/p2p/pyrosimple/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://kannibalox.github.io/pyrosimple/";
> +    description = "A rTorrent client and Python 3 fork of the pyrocore tools";
> +    license = licenses.gpl3Plus;
> +    changelog = "https://github.com/kannibalox/pyrosimple/blob/v${version}/CHANGELOG.md";
> +    platforms   = platforms.all;

`inotify` only works on linux, should this be platforms.linux or does it work without inotify on other plaforms?
