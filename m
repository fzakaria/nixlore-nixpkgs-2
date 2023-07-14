From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: use cctools-port
Date: Fri, 14 Jul 2023 22:32:53 +0000
Message-ID: <243527.c1636514945@nixpkgs.nixlore.dev>
In-Reply-To: <243527@nixpkgs.nixlore.dev>
References: <243527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243527#issuecomment-1636514945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a PR in #243440 addressing this problem in a different way. I don't have a strong opinion on which one we take. Which one do you prefer?

I don’t feel strongly either way. If your change (presumably using `isMachO` to test?) produces a working bootstrap tools, it’s probably more forward-looking than continuing to use cctools-port. On the other hand, the stdenv bootstrap starts from cctools-port and builds from there.
