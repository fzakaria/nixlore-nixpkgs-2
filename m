From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: adjust isCompatible description
Date: Thu, 13 May 2021 15:18:45 +0000
Message-ID: <113982.c840632852@nixpkgs.nixlore.dev>
In-Reply-To: <113982@nixpkgs.nixlore.dev>
References: <113982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113982#issuecomment-840632852
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree "category" is over kill, but i rather call it a "partial order" than mere relation. I think "partial orders" (or "preorders) are pedestrian enough, and the vast majority of the relations that arise during packaging are partial orders, so that's the most useful concept to nudge at.

Otherwise looks good; those are partial order axioms (and we might link wikipedia) but it's fine to include them.
