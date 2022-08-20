From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "hare: do not set HARECACHE on the setup hook"
Date: Sat, 20 Aug 2022 16:21:49 +0000
Message-ID: <187291.c1221359386@nixpkgs.nixlore.dev>
In-Reply-To: <187291@nixpkgs.nixlore.dev>
References: <187291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187291#issuecomment-1221359386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely this is not good.

As I have said before, when using `nix develop`, setting HARECACHE as above creates an inaccessible directory, breaking the build. When I removed this, the nix shell worked.

For now I will close this and keep the conversation on the other PR.
