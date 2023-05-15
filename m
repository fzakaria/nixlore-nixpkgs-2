From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_0: make it use OpenSSL 3
Date: Mon, 15 May 2023 06:46:55 +0000
Message-ID: <231899.rc1193391560@nixpkgs.nixlore.dev>
In-Reply-To: <231899.rc1193290581@nixpkgs.nixlore.dev>
References: <231899@nixpkgs.nixlore.dev> <231899.rc1193290581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231899#discussion_r1193391560
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -84,8 +91,7 @@ let
>            ++ (op fiddleSupport libffi)
>            ++ (ops cursesSupport [ ncurses readline ])
>            ++ (op zlibSupport zlib)
> -          ++ (op (!atLeast31 && opensslSupport) openssl_1_1)

It wouldn't build `ruby_2_7`, do we still have it?
