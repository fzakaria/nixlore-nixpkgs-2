From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.11.39 -> 3.11.48
Date: Sun, 06 Nov 2022 20:15:28 +0000
Message-ID: <199886.r1169646661@nixpkgs.nixlore.dev>
In-Reply-To: <199886@nixpkgs.nixlore.dev>
References: <199886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199886#pullrequestreview-1169646661
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Bumping the Wayland version on a stable release seems like a bad idea (could cause lots of unnecessary breakages and should go through staging anyway). Adding something like wayland_1_21 could be fine but tbh I'm not sure if it'll be worth it with the NixOS 22.11 release imminent (well, 20 days or so).

And please consider https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches when backporting changes (`cherry-pick -x`!).
