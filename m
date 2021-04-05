From: "SEbbaDK" <SEbbaDK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3wsr: init at 1.3.1
Date: Mon, 05 Apr 2021 16:12:58 +0000
Message-ID: <117377.rc607176681@nixpkgs.nixlore.dev>
In-Reply-To: <117377.rc599769045@nixpkgs.nixlore.dev>
References: <117377@nixpkgs.nixlore.dev> <117377.rc599769045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117377#discussion_r607176681
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wsr.nix b/pkgs/applications/window-managers/sway/wsr.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoSha256 = "15wa03279lflr16a6kw7zcn3nvalnjydk9g6nj7xqxmc7zkpf0rm";
> +
> +  nativeBuildInputs = [ python3 ];
> +  buildInputs = [ libxcb ];
> +
> +  doCheck = false;

Included in newest commits
