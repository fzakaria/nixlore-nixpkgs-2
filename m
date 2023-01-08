From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 19:42:55 +0000
Message-ID: <208752.rc1064192823@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064158605@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064158605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064192823
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [ makeWrapper ]
> +  ++ lib.optionals stdenv.isLinux [ wrapQtAppsHook ];
> +
> +  buildInputs = [
> +    qtbase
> +    qtdeclarative
> +    qtsvg
> +    qtwayland

Fixed
