From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 06:40:59 +0000
Message-ID: <191698.c2134455044@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-2134455044
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it okay to backport this PR

> I don't think it's too late to backport

I think we should maybe get a second opinion on this; breaking changes are restricted <4 weeks before [24.05's release](https://github.com/NixOS/nixpkgs/issues/303285) and changing the `clang-tools_*` attributes to aliases could be construed as breaking.

> Imo, release note entries are not that important for something like this.

I think it's worth having, especially since the intent (as per the OP) is to phase out the aliases that were added.
