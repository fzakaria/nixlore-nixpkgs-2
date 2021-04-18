From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: fix desktop integration
Date: Sun, 18 Apr 2021 19:16:07 +0000
Message-ID: <119738.c822045239@nixpkgs.nixlore.dev>
In-Reply-To: <119738@nixpkgs.nixlore.dev>
References: <119738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119738#issuecomment-822045239
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't think so. Exec refers to cryptomator, which should be in `PATH` so this works. And I think the icon is also somhow relative to `current-system`.

It is working like this at least on Plasma and there are other examples in nixpkgs where this is done like [this](https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/applications/networking/protonvpn-gui/default.nix#L21)
