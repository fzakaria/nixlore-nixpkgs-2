From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.85.1 -> 1.85.2
Date: Mon, 12 Jun 2023 15:56:14 +0000
Message-ID: <236684.c1587617070@nixpkgs.nixlore.dev>
In-Reply-To: <236684@nixpkgs.nixlore.dev>
References: <236684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236684#issuecomment-1587617070
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-> https://github.com/NixOS/nixpkgs/pull/237379

I don't think the linked issue is related because it only applies to running single tests. However, for whatever reason on aarch64 we seem to have a notable timing issue, so I simply disabled parallelism there until upstream finds a fix.
