From: "chrisguida" <chrisguida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.05.2 -> 23.08
Date: Wed, 06 Sep 2023 03:21:19 +0000
Message-ID: <253310.c1707596481@nixpkgs.nixlore.dev>
In-Reply-To: <253310@nixpkgs.nixlore.dev>
References: <253310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253310#issuecomment-1707596481
X-GitHub-Login: chrisguida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shebang updated here https://github.com/NixOS/nixpkgs/pull/253539

clnrest doesn't start, but at least it doesn't take down your whole node now.

we need a better solution for python dependencies.

this seems promising https://github.com/nix-community/poetry2nix

but we'd need to convert clnrest's requirements.txt file into a poetry project

also see: https://github.com/ElementsProject/lightning/issues/6637#issuecomment-1707595266
