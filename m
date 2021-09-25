From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma: #135934 follow-up corrections
Date: Sat, 25 Sep 2021 11:38:36 +0000
Message-ID: <139298.c927108648@nixpkgs.nixlore.dev>
In-Reply-To: <139298@nixpkgs.nixlore.dev>
References: <139298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139298#issuecomment-927108648
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

Probably the way to go is to separate this out of node-packages, recently that is what happened to `mirakurun`. it was a little controversial since it added a yarn.nix generated dependency file that was 17k lines. Essentially if you want to separate this, you have to generate a nix file with node2nix or yarn2nix.
