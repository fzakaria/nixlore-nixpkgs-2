From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimPackages.pixie: 1.1.3 -> 3.1.2
Date: Sun, 02 Jan 2022 18:40:10 +0000
Message-ID: <153233.c1003757673@nixpkgs.nixlore.dev>
In-Reply-To: <153233@nixpkgs.nixlore.dev>
References: <153233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153233#issuecomment-1003757673
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@Ericson2314 I cannot figure out how to get `propagatedBuildInputs` to be recursively collected for the Nim builder, do you know what I might be missing?~~

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/nim-packages/build-nim-package/default.nix
https://github.com/ehmry/nixpkgs/blob/pixie/pkgs/development/nim-packages/nim_builder/nim_builder.nim#L100
