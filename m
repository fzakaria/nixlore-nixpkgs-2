From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 07:29:37 +0000
Message-ID: <122068.c841615501@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841615501
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though this commit fixed very many packages, surprisingly it also has regressions of some packages complaining about `dlopen`, e.g. https://hydra.nixos.org/build/142981606

I made a fix, but probably not the best fix. Should lua packages pass `-ldl` to all package builds? glibc is likely to be in the closure anyway
