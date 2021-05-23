From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: init at 6.6.0
Date: Sun, 23 May 2021 18:54:38 +0000
Message-ID: <124177.c846608287@nixpkgs.nixlore.dev>
In-Reply-To: <124177@nixpkgs.nixlore.dev>
References: <124177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124177#issuecomment-846608287
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124177` at e8bcaa22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- retroshare

  1 suggestion:

- warning: unused-argument

Unused argument: `opencv`.
Near pkgs/applications/networking/p2p/retroshare/default.nix:2:54:
```
  |
2 | , speex, libmicrohttpd, libxml2, libxslt, sqlcipher, opencv, rapidjson
  |                                                      ^
```
