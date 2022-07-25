From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Mon, 25 Jul 2022 08:33:09 +0000
Message-ID: <180327.c1193749374@nixpkgs.nixlore.dev>
In-Reply-To: <180327@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#issuecomment-1193749374
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jiegec I will check this patch and update PR. But AFAIK `if [ "$linkerOutput" != "/dev/null" ]; then` not only for qt but also for some qt dependencies.

Yes, but that rebuilds the toolchain, and this pr should be moved to target staging branch for that.
