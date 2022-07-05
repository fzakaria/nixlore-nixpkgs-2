From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Tue, 05 Jul 2022 12:48:10 +0000
Message-ID: <173661.r1028576501@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#pullrequestreview-1028576501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nixos/modules/profiles/minimal.nix`` is also used for containers, right? Then I don't think we should disable man pages there. Also we should think about removing ``environment.noXlibs`` as it can cause quite weird problems when building certain packages and you didn't think about it while debugging.
