From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 16:36:33 +0000
Message-ID: <159279.c1036396074@nixpkgs.nixlore.dev>
In-Reply-To: <159279@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#issuecomment-1036396074
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the review a PR was submitted upstream to remove the need for the `fakeGit` hack: https://github.com/paritytech/substrate/pull/10845. This will need to eventually reach polkadot (which depends on the upstream project), I will personally keep track of it and remove the hack when that's done (probably in v0.9.18).
