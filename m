From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ben-nanonote: drop
Date: Fri, 10 Dec 2021 06:04:50 +0000
Message-ID: <149914.c990643678@nixpkgs.nixlore.dev>
In-Reply-To: <149914@nixpkgs.nixlore.dev>
References: <149914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149914#issuecomment-990643678
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'd need to drop `xburst-tools` as well then.

We can replace by the other mips target we have. It only needs the compiler not the libc, that does not evaluate.
