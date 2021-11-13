From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 16:02:06 +0000
Message-ID: <145752.c968090968@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968090968
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try backporting those two patches instead?

https://github.com/python/mypy/pull/10183
https://github.com/python/mypy/pull/11531

I think this should work.

Edit: actually this looks like a bad idea, since like you said, maybe they removed the `typed_ast` requirement only on newer versions of `mypy`.

I still think patching it to support newer versions of `typed_ast` should be safe(ish). At least it is worth a try.
