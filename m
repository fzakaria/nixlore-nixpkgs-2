From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Mon, 17 Jul 2023 15:41:12 +0000
Message-ID: <194310.c1638399349@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1638399349
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no technically reason to not use our libraries, or is there other than it could fail with later updates?

Well, as the point of the package is fingerprint falsification, without comprehensive fingerprint tests we don't know if a no-downside (in the cooperative settings) improvement in a dependency breaks the illusion.

(This, though, also makes availability of a binary package useful — even though it's great to have a source build too)
