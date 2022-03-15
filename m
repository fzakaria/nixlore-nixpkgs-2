From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Tue, 15 Mar 2022 10:53:18 +0000
Message-ID: <153476.c1067841354@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1067841354
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just changed it to refer to python3, and it also resolved the dependency issue during testing. I don't know how to best handle such cases when a derivation works well with both Python 2 and 3 but at least the default behavior is less surprising this way. If one wants they can still override with `python3 = python` even though it looks very ugly, but I think that it does make sense to somewhat discourage accidental adoption of new Python 2 code anyway.
