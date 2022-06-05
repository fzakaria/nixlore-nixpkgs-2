From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sun, 05 Jun 2022 20:05:49 +0000
Message-ID: <176225.c1146875148@nixpkgs.nixlore.dev>
In-Reply-To: <176225@nixpkgs.nixlore.dev>
References: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146875148
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for digging into and figuring out the cause of this issue! I find your proposed fix as the best (most principled) solution, even if it will require some work to fix past fix-output derivations.
