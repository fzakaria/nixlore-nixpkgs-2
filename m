From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] eiwd: init at 2.8-1
Date: Fri, 03 Nov 2023 04:17:32 +0000
Message-ID: <208844.rc1381145197@nixpkgs.nixlore.dev>
In-Reply-To: <208844.patch.57cb2ad0f64c@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev> <208844.patch.57cb2ad0f64c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844#discussion_r1381145197
X-GitHub-Login: Artturin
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

empty
