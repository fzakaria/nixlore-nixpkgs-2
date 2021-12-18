From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.11] pipewire: make valgrind an optional dependency
Date: Sat, 18 Dec 2021 23:39:02 +0000
Message-ID: <151164.c997300128@nixpkgs.nixlore.dev>
In-Reply-To: <151164@nixpkgs.nixlore.dev>
References: <151164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151164#issuecomment-997300128
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing I'm not sure about introducing to stable users is the unrelated changing of the calling convention - i.e. removal of all the `? null` arguments. Could break some peoples setups.
