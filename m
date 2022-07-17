From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 10:02:17 +0000
Message-ID: <181819.c1186465717@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1186465717
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need `hicolor-icon-theme`: `gnome.adwaita-icon-theme` used instead
And, "vulkan things", I think, mostly already requested in `steam.run`
Also, we already have `gnutls` (look into `steam-run` part)
