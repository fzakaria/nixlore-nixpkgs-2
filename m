From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Tue, 27 Dec 2022 21:45:38 +0000
Message-ID: <205689.c1366195454@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366195454
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable unit tests and set an alternative lib name, as suggested in #208013. I omitted `-DMZ_LIBCOMP=OFF`.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- linphone
- minizip-ng
