From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Tue, 05 Apr 2022 17:07:59 +0000
Message-ID: <138418.c1089059253@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-1089059253
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many of those probably aren't really needed.

Those guts should never have been exposed.
Also we should program with proper composition and less `removeAttrs args`. I suspect that will save a lot too. It's the kind of "radical" change we need for [`outputOf`](https://github.com/NixOS/rfcs/blob/master/rfcs/0092-plan-dynamism.md) anyway.

Maybe create an issue if you want to discuss this more? It's a bit off topic here.
