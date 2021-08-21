From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Hardened Kernels 2021-08-18
Date: Sat, 21 Aug 2021 10:24:58 +0000
Message-ID: <135008.c903095682@nixpkgs.nixlore.dev>
In-Reply-To: <135008@nixpkgs.nixlore.dev>
References: <135008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135008#issuecomment-903095682
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 we were doing that on purpose (unfortunately) in https://github.com/NixOS/nixpkgs/pull/134692 to not delay security updates by waiting for hardened. The easiest solution may be to actually use different sources for hardened where the patches apply.

In case you're using these kernels, do you want to make suhc a change? :)
