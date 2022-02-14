From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest-httpbin test failed due to override in octoprint
Date: Mon, 14 Feb 2022 11:44:33 +0000
Message-ID: <159864.c1038988220@nixpkgs.nixlore.dev>
In-Reply-To: <159864@nixpkgs.nixlore.dev>
References: <159864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159864#issuecomment-1038988220
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it seems it wasn't just `pytest-httpbin` (at least not in aarch64). Anyway, I submitted a PR which should fix the build issues introduced by recent Python upgrades.
