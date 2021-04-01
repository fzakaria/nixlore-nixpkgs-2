From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: init at v3.5
Date: Thu, 01 Apr 2021 18:44:53 +0000
Message-ID: <118261.c812100278@nixpkgs.nixlore.dev>
In-Reply-To: <118261@nixpkgs.nixlore.dev>
References: <118261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118261#issuecomment-812100278
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118261` at c2d9f8ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spotify-qt

  1 suggestion:

- warning: unused-argument

Unused argument: `wrapQtAppsHook`.
Near pkgs/applications/audio/spotify-qt/default.nix:2:3:
```
  |
2 | , wrapQtAppsHook
  |   ^
```
