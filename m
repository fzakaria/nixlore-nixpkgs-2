From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Mon, 14 Dec 2020 08:42:44 +0000
Message-ID: <106000.c744279203@nixpkgs.nixlore.dev>
In-Reply-To: <106000@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#issuecomment-744279203
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while at it can you also replace `builtins.toFile` by `writeTextFile` [here](https://github.com/NixOS/nixpkgs/blob/2484dad2a95bdbc9e989217ab8cd992c096c9652/pkgs/applications/networking/browsers/firefox/wrapper.nix#L152) ?
(currently this pr fixes one occurrence but not the other).
