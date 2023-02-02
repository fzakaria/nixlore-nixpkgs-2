From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing_bcachefs: 6.1.9-unstable-2022-12-29 -> 6.1.3-unstable-2023-02-01
Date: Thu, 02 Feb 2023 23:02:33 +0000
Message-ID: <214265.c1414487497@nixpkgs.nixlore.dev>
In-Reply-To: <214265@nixpkgs.nixlore.dev>
References: <214265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214265#issuecomment-1414487497
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can probably save ob updating stuff in several places if you instead create another package with a normal kernel (making sure it isn't built by Hydra), and pass it to the bcachefs package as the kernel argument. Makes it easy for people to switch it out with their own, too.

And easier to review too. Done. I'll remove from draft once I assure it properly builds.
