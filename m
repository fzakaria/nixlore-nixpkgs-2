From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.openldap: fix static build, mark as broken due failing tests
Date: Thu, 01 Jun 2023 09:22:18 +0000
Message-ID: <235270.r1454994989@nixpkgs.nixlore.dev>
In-Reply-To: <235270@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270#pullrequestreview-1454994989
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think setting `doCheck` to something that either matches musl or static builds would be more appropriate since the current way prevents any package that depends on openldap from being statically built.
