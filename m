From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Simplify screen sharing
Date: Tue, 20 Jul 2021 09:32:56 +0000
Message-ID: <123034.c883247776@nixpkgs.nixlore.dev>
In-Reply-To: <123034@nixpkgs.nixlore.dev>
References: <123034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123034#issuecomment-883247776
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks screen sharing if the user already has `extraPortals = with pkgs; [ xdg-desktop-portal-wlr ];` set.
