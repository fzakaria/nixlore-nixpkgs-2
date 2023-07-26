From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recursive overlays
Date: Wed, 26 Jul 2023 06:26:46 +0000
Message-ID: <245417.c1651056097@nixpkgs.nixlore.dev>
In-Reply-To: <245417@nixpkgs.nixlore.dev>
References: <245417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245417#issuecomment-1651056097
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that would add a lot of complexity for little gain

Right now the overlay mechanism is simple with lib.extends https://github.com/NixOS/nixpkgs/blob/12f21439d54693eb07647b27ba05c9e2163ab2b4/pkgs/top-level/stage.nix#L286



Sets like those should use makeScope so they get `.overrideScope`
