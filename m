From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Mon, 21 Feb 2022 02:43:59 +0000
Message-ID: <161140.rc810741869@nixpkgs.nixlore.dev>
In-Reply-To: <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r810741869
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    url = "https://github.com/lunasorcery/pridecat.git";
> +    rev = commit;
> +    sha256 = "0gy6rsjz1qnf45262w7j5fbf5p232mzmwx9hhxbm3xi1pdnqn89z";
> +  };
> +  patches = [ ./fix_install.patch ];
> +
> +  meta = with lib; {
> +    description = "";

Please include a description.
