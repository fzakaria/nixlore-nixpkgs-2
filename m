From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.3
Date: Tue, 11 May 2021 16:18:09 +0000
Message-ID: <120325.c838772772@nixpkgs.nixlore.dev>
In-Reply-To: <120325@nixpkgs.nixlore.dev>
References: <120325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120325#issuecomment-838772772
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what to do about this PR. Should we merge it or not and do we even have a choice?

Ok, so my current plan is the following: Wait for the NixOS 21.05 branch-off on May 21st then merge this (likely 21.0.4 by then) into master and merge #119558 a few days/weeks after that (also depending on how it goes).
(Alternatively we could already merge this and revert it for NixOS 21.05 but that likely only makes testing more difficult.)
