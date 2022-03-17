From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: remove ncurses flag
Date: Thu, 17 Mar 2022 09:19:14 +0000
Message-ID: <164524.c1070602524@nixpkgs.nixlore.dev>
In-Reply-To: <164524@nixpkgs.nixlore.dev>
References: <164524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524#issuecomment-1070602524
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, let's separate the issues. I was thinking to maybe use an approach similar to nixpkgs-review to determine the transitively changed pkgs and then filter for those which contain `ncurses` in their `buildInputs`. But I have no idea how nixpkgs-review works or how it determines the delta.
