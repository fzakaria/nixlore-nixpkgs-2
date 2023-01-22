From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 22 Jan 2023 19:08:47 +0000
Message-ID: <181787.rc1083527152@nixpkgs.nixlore.dev>
In-Reply-To: <181787.rc1027241746@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.rc1027241746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1083527152
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
> @@ -1,46 +1,86 @@
> [...]
>    '';
>  
> -  preConfigure = ''
> -    ./autogen.sh
> -  '';
> +  patches = [
> +    ./cargo-lock.patch
> +  ];

Fixed
