From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Tue, 07 Jun 2022 18:55:38 +0000
Message-ID: <176375.rc891602770@nixpkgs.nixlore.dev>
In-Reply-To: <176375.rc891557827@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev> <176375.rc891557827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#discussion_r891602770
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -350,18 +358,17 @@ with prev;
>  
>      buildInputs = [ pkgs.pkg-config pkgs.libuv ];
>  
> -    doInstallCheck = true;

because they've removed the tests from the tarball (NB: I had enabled the test in the previous update so I am a bit sad)
