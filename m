From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkShell: make it buildable
Date: Sun, 02 Jan 2022 14:13:55 +0000
Message-ID: <153194.c1003722439@nixpkgs.nixlore.dev>
In-Reply-To: <153194@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194#issuecomment-1003722439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also write out a shell script that behaves like a better `nix-shell`.

Right now, the output is a single file with no room for extension, because it is not a directory. A good first step is to write to `$out/env.sh` instead, so other files can be added.
