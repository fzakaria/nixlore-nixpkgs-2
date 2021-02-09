From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Tue, 09 Feb 2021 15:37:51 +0000
Message-ID: <112373.c776030191@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-776030191
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> personally, I think fixing the failing builds will be less effort. However, out-of-tree code might break, so it might be best to prune the multiple outputs.

I suggest to leave out 7902256cfd1aeec4867e9f3f2fe30b05f6c151b1 from the back port. That seems to be the best compromise with the lowest risk of unintended breakage (crossing my fingers that the `openblas` update itself works just fine ;) ).
