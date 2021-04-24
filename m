From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sat, 24 Apr 2021 15:04:56 +0000
Message-ID: <91218.c826106169@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-826106169
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ahdyt that's a great point, thank you! I missed that comment completely. One thing though: if I create a file like that (e.g. `xdg.nix`), how do I make sure I have the module available under `/run/current-system/sw/bin`? Is it something like `nix-env ??? xdg.nix`? I tried several things but they all failed (Sorry, I'm a NixOS newbie)
