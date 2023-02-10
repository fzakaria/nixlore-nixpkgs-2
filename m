From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Fri, 10 Feb 2023 22:54:58 +0000
Message-ID: <214906.c1426450133@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-1426450133
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure how much this is in scope of this PR but we might want to set strictDeps for the fixed packages to avoid similar regressions in the future.

I'm a bit scared of `strictDeps` with graphical stuff because of it causing problems with `wrapGAppsHook` (not sure if that's fixed by now), and I've already gone through about 60 packages (got a batch not pushed yet), so I'll leave that for future work.
