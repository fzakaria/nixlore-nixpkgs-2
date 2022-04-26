From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-aiohttp: 1.0.3 -> 1.0.4
Date: Tue, 26 Apr 2022 15:27:23 +0000
Message-ID: <170368.c1109938483@nixpkgs.nixlore.dev>
In-Reply-To: <170368@nixpkgs.nixlore.dev>
References: <170368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170368#issuecomment-1109938483
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As indicated by CI, this breaks the home-assistant derivation from evaluating because it overrides part of src on this derivation and this was changed from fetchPypi to fetchFromGitHub.
