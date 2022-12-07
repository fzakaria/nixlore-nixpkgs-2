From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Wed, 07 Dec 2022 07:21:59 +0000
Message-ID: <202772.c1340506590@nixpkgs.nixlore.dev>
In-Reply-To: <202772@nixpkgs.nixlore.dev>
References: <202772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202772#issuecomment-1340506590
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the openssl patches are an issue, would it be possible to do a PR with only the 3.1.2 -> 3.1.3 which doesn't appear to have that problematic patch?

It's the opposite, the 2.7.x and 3.0.x updates can be merged by just removing the unnecessary OpenSSL patch (might as well update the patchset source revision). The 3.1.3 version is the problematic broken package.
