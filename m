From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] eiwd: init at 2.8-1
Date: Fri, 03 Nov 2023 06:15:55 +0000
Message-ID: <208844.rc1381193153@nixpkgs.nixlore.dev>
In-Reply-To: <208844.rc1381145197@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev> <208844.rc1381145197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844#discussion_r1381193153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiwd/package.nix b/pkgs/by-name/ei/eiwd/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ] ++ lib.optionals enableManpages [
> +    docutils    # only for the man pages
> +  ];
> +
> +  buildInputs = [ ];

a9318342a3ad
