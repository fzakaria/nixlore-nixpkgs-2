From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Fri, 14 May 2021 11:47:57 +0000
Message-ID: <121652.c841194156@nixpkgs.nixlore.dev>
In-Reply-To: <121652@nixpkgs.nixlore.dev>
References: <121652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121652#issuecomment-841194156
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres please look for open PRs first. There was already #119963.

This also breaks `nixosTests.cagebreak`, which CI indicates (unfortunately failed builds always (IIRC) count as neutral checks so you need to look at the details): https://github.com/NixOS/nixpkgs/runs/2503781716

This happens sometimes but should be avoided.
