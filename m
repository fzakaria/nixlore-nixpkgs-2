From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Tue, 21 Sep 2021 23:57:32 +0000
Message-ID: <137649.c924471943@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-924471943
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was able to fix this by removing the `firefox-wayland` package from my home-manager config and adding it to my nixos-config.

Not sure if this helps anyone here debug the issue, but it's worth a look.

EDIT: Well, menus are fixed. Tooltips are still messed up.
