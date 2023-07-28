From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miriway: unstable-2023-04-25 -> unstable-2023-07-27
Date: Fri, 28 Jul 2023 09:40:55 +0000
Message-ID: <244136.c1655387035@nixpkgs.nixlore.dev>
In-Reply-To: <244136@nixpkgs.nixlore.dev>
References: <244136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244136#issuecomment-1655387035
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to https://github.com/Miriway/Miriway/commit/bfa3bdea552a9b36ba5828e667e847d05a7310fc, corrects `GDK_USE_PORTAL=none` to `GTK_USE_PORTAL=0` in the default config.

~~VM test is borked until #245880 is merged.~~
Should be good now.

@ofborg build miriway.passthru.tests
