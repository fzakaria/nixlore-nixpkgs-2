From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Tue, 12 Jan 2021 23:09:25 +0000
Message-ID: <105843.rc556157069@nixpkgs.nixlore.dev>
In-Reply-To: <105843.rc535843132@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.rc535843132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r556157069
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "${name}";
> +    repo = "${name}";
> +    rev =  "v${version}";
> +    sha256 = "1fgpwgvyw992mbiawgza34427aakn5zrik3sjld0i924a9d17qwg";
> +  };
> +
> +  # This ugly mess is to not build or link the unittests, which do not compile with c++17
> +  preConfigure = ''

Redone as an explicit patch, as recommended.
