From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 15:15:24 +0000
Message-ID: <175335.rc885769870@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885713311@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885713311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885769870
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sqlite
> +    unbound
> +    zeromq
> +  ];
> +
> +  cmakeFlags = [
> +    "-DWITH_BOOTSTRAP=OFF" # we provide bootstrap files manually
> +    "-DWITH_LTO=OFF"

Actually it seems to work now with 0.9.9.
