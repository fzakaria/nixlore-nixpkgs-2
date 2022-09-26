From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 04:38:29 +0000
Message-ID: <192958.c1257470972@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257470972
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I didn't even think to try that because I thought a.attr when attr does not exist was always an error, no matter what operator you put after that.

Huh, yeah I expected the same. Seems though if a sub-expression errors, any parent expression ought to error as well... TIL!
