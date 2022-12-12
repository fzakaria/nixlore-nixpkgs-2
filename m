From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Mon, 12 Dec 2022 11:02:06 +0000
Message-ID: <205643.c1346276387@nixpkgs.nixlore.dev>
In-Reply-To: <205643@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643#issuecomment-1346276387
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier good point about the ordering, that indeed eluded me. I'm skeptical about changing the order haphazardly, as it (implicitly, but still) tells readers of the TOC something about relative importance and can be used to guide their attention.

Even if it's more cumbersome I'd prefer to instead pass the sections around as a list. @roberth what do you think?
