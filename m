From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix datadir location
Date: Sat, 24 Jul 2021 00:22:00 +0000
Message-ID: <131279.c885972266@nixpkgs.nixlore.dev>
In-Reply-To: <131279@nixpkgs.nixlore.dev>
References: <131279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131279#issuecomment-885972266
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's the pr that added those substitutePlaces
https://github.com/NixOS/nixpkgs/pull/89657

perhaps try replaceRuntimeDependencies and see what happens?
https://search.nixos.org/options?channel=21.05&show=system.replaceRuntimeDependencies&from=0&size=50&sort=relevance&query=replaceruntime
