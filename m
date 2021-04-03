From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bokeh: add comment to update together with panel, zigbee2mqtt: add upgrade warning
Date: Sat, 03 Apr 2021 15:32:33 +0000
Message-ID: <118412.c812881108@nixpkgs.nixlore.dev>
In-Reply-To: <118412@nixpkgs.nixlore.dev>
References: <118412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118412#issuecomment-812881108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might as well drop the package if we cannot update it.

To clarify: This would probably better be kept in a NUR repo, in fact I imported it into mine, so it's available at `nur.repos.mweinelt.zigbee2mqtt` now.
