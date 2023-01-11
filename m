From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Haskell: fix binrep package
Date: Wed, 11 Jan 2023 22:21:02 +0000
Message-ID: <210212.c1379560268@nixpkgs.nixlore.dev>
In-Reply-To: <210212@nixpkgs.nixlore.dev>
References: <210212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210212#issuecomment-1379560268
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raehik Looks like ofborg is complaining that binrep is still failing to compile because of a version constraint on `refined`: https://github.com/NixOS/nixpkgs/pull/210212/checks?check_run_id=10590830926

Are you able to reproduce this error locally?

_edit_: Oh, I see on Matrix that you've released a new version of binrep to Hackage, and you'll need the hackage pin in Nixpkgs bumped before binrep is expected to compile correctly?
