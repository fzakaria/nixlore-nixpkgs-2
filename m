From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Thu, 04 May 2023 18:05:54 +0000
Message-ID: <227485.rc1185345747@nixpkgs.nixlore.dev>
In-Reply-To: <227485.rc1185263592@nixpkgs.nixlore.dev>
References: <227485@nixpkgs.nixlore.dev> <227485.rc1185263592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485#discussion_r1185345747
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -19,16 +30,24 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [ libiconv ]
> +    ++ lib.optionals withSqlite [ sqlite.dev ]

Adopted change locally; will be fixed next time I force-push.
