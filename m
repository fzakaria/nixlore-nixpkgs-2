From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Sat, 28 Aug 2021 19:38:00 +0000
Message-ID: <130824.c907679305@nixpkgs.nixlore.dev>
In-Reply-To: <130824@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#issuecomment-907679305
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It shouldn't be that hard to package it since its written in C, building from source is always preferable in nixpkgs.

I've tried packaging this from source and found it to be quite difficult. It has multiple components that have to be compiled and I think they have to reference each other. And most of the shell scripts written to help you don't work with nix. I think it would be good to open a PR with ventoy to improve that situation, but thats work someone has to do.

I would suggest we start with a binary package to honor the work that has already been done for this package. Building from source can always happen in the future.
