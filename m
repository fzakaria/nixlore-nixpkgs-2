From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: 1.8.52 -> 1.8.53
Date: Sun, 14 Aug 2022 14:11:39 +0000
Message-ID: <186360.c1214386235@nixpkgs.nixlore.dev>
In-Reply-To: <186360@nixpkgs.nixlore.dev>
References: <186360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186360#issuecomment-1214386235
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there are a bunch of dependencies not included in `install_requires`. Looking at `setup.py`, it looks like the full list is here: https://github.com/ArduPilot/MAVProxy/blob/master/setup.py#L35, so we should probably just add all of those.
