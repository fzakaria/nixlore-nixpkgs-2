From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Fri, 11 Feb 2022 19:07:31 +0000
Message-ID: <154969.c1036528158@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1036528158
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `tomlkit` update broke `remarshal` which is used by `pkgs.formats` (fixed in #159074)

https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix

Were there any tests to catch this? since pkgs.formats is used in quite a lot of modules and is a pain to fix without waiting for fixes to hit unstable
If not maybe we need more tests around "pkgs-lib"?
