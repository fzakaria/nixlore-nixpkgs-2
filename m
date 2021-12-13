From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Mon, 13 Dec 2021 18:24:00 +0000
Message-ID: <150487.rc768011991@nixpkgs.nixlore.dev>
In-Reply-To: <150487.patch.14672b9fd1b0@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev> <150487.patch.14672b9fd1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#discussion_r768011991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-jdenticon/default.nix b/pkgs/development/libraries/qt-jdenticon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1dk2cmz34pdn79k6lq6jlbvy0gfp0w2vv1w4f8c9xmgmf6brcxq1";
> +  };
> +
> +  nativeBuildInputs = [ qmake ];
> +  buildInputs = [ qtbase ];
> +
> +  dontWrapQtApps = true;

Why do you need this?
