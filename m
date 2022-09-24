From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add `withPcsc` flag to disable PC/SC support
Date: Sat, 24 Sep 2022 17:29:30 +0000
Message-ID: <191588.r1119308328@nixpkgs.nixlore.dev>
In-Reply-To: <191588@nixpkgs.nixlore.dev>
References: <191588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191588#pullrequestreview-1119308328
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was also previously using `pcsclite = null` to avoid the dependency chain to spidermonkey.

I tested this PR on x86_64 NixOS master and gnupg seems to build and run fine with `withPcsc` set to `false`.

Reviewed-by: ivan <ivan@users.noreply.github.com>
