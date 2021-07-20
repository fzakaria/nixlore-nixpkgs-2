From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Simplify screen sharing
Date: Tue, 20 Jul 2021 12:25:15 +0000
Message-ID: <123034.c883350857@nixpkgs.nixlore.dev>
In-Reply-To: <123034@nixpkgs.nixlore.dev>
References: <123034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123034#issuecomment-883350857
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both issues are resolved when xdg.portal.enable = true is removed.

Isn't that the actual issue then (enabling this in both the NixOS and Home Manager configurations)?

> `ln: failed to create symbolic link '/nix/store/lj3zw0xfqh4h51vwjrfkv1kvhij3hipk-user-units/xdg-desktop-portal-wlr.service': File exists`

That also isn't ideal but I don't think this warrants changing the Sway module (not sure if there's a meta issue for this case is only an example/instance of the underlying problem).
