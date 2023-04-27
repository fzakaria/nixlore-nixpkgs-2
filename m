From: "noahp" <noahp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtrx: 8.4.0 -> 8.5.0
Date: Thu, 27 Apr 2023 19:21:23 +0000
Message-ID: <225953.c1526231473@nixpkgs.nixlore.dev>
In-Reply-To: <225953@nixpkgs.nixlore.dev>
References: <225953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225953#issuecomment-1526231473
X-GitHub-Login: noahp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, this was due to setuptools update tripping on a pretty sketchy bit in the dtrx setup.cfg. It's now fixed in dtrx 8.5.1 (also pushed to PyPI):
https://github.com/dtrx-py/dtrx/releases/tag/8.5.1
