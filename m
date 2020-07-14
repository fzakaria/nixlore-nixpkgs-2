From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gnome3: enable debug mode
Date: Tue, 14 Jul 2020 15:29:29 +0000
Message-ID: <93089.c658247462@nixpkgs.nixlore.dev>
In-Reply-To: <93089@nixpkgs.nixlore.dev>
References: <93089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93089#issuecomment-658247462
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `machine # # Failed to parse arguments: Cannot open display:`

I would expect this to be just a symptom, we would need to wade through these logs to see if we can find a cause:

failure: https://hydra.nixos.org/build/123927417/nixlog/1
success: https://hydra.nixos.org/build/123782525/nixlog/13
