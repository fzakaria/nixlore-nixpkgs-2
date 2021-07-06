From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuldaq: init at 1.2.0
Date: Tue, 06 Jul 2021 22:53:46 +0000
Message-ID: <129469.c875134715@nixpkgs.nixlore.dev>
In-Reply-To: <129469@nixpkgs.nixlore.dev>
References: <129469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129469#issuecomment-875134715
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129469` at 2d790357 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libuldaq

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libuldaq/default.nix:13:15:
```
   |
13 |   patches = [ ./0001-uldaq.patch ];
   |               ^
```
