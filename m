From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Wed, 19 Apr 2023 20:04:41 +0000
Message-ID: <227124.c1515309464@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#issuecomment-1515309464
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, `lib` is also a dumpster fire, but shorter to type. It's weird to have functions only available in `builtins` and not in `lib`. Especially `removeAttrs` that has been around for so long, I keep bumping against this.

I agree that the ordering of the arguments is not intuitive. There are always weird corners in languages and historical accidents. You learn them by heart and live with them, it's not a big deal. As you noted, it would be even worse if the ordering was reversed in `lib`.
