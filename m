From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Tue, 06 Apr 2021 01:43:01 +0000
Message-ID: <117217.c813762368@nixpkgs.nixlore.dev>
In-Reply-To: <117217@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#issuecomment-813762368
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now removed `DiskArbitration` as a direct dependency of `sshfs` because after #117360, `DiskArbitration` is in the `propagatedBuildInputs` of `macfuse-stubs`.
