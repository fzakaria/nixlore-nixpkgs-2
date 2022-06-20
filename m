From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.51 -> 0.3.52
Date: Mon, 20 Jun 2022 08:53:30 +0000
Message-ID: <178212.r1011921654@nixpkgs.nixlore.dev>
In-Reply-To: <178212@nixpkgs.nixlore.dev>
References: <178212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178212#pullrequestreview-1011921654
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream has already reverted the change to default sample rates since it was causing breakage. I recommend pulling in that patch until 0.3.53: https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/16a7c274989f47b0c0d8ba192a30316b545bd26a.patch

Otherwise LGTM. Haven't tried building though.
