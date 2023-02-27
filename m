From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix pythonImportsCheck usage
Date: Mon, 27 Feb 2023 11:17:21 +0000
Message-ID: <218388.c1446150453@nixpkgs.nixlore.dev>
In-Reply-To: <218388@nixpkgs.nixlore.dev>
References: <218388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218388#issuecomment-1446150453
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build python310Packages.gpaw

Good catch. :grimacing: This requires `openssh` in `checkInputs` so that MPI works in the tests.
