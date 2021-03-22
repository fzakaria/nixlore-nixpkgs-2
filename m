From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: add darwin build
Date: Mon, 22 Mar 2021 15:20:50 +0000
Message-ID: <117217.c804146701@nixpkgs.nixlore.dev>
In-Reply-To: <117217@nixpkgs.nixlore.dev>
References: <117217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117217#issuecomment-804146701
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put the warning about macFUSE in `macfuse-stub.passthru.warning` so that packages other than sshfs can also make use of it.
