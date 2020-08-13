From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake: Set CMAKE_OSX_ only on Darwin?
Date: Thu, 13 Aug 2020 21:31:54 +0000
Message-ID: <94952.c673720888@nixpkgs.nixlore.dev>
In-Reply-To: <94952@nixpkgs.nixlore.dev>
References: <94952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94952#issuecomment-673720888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use a Nix conditional? It should spare at least the Darwin rebuilds if done right.
