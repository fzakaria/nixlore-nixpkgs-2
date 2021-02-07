From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 23:45:08 +0000
Message-ID: <112335.c774790448@nixpkgs.nixlore.dev>
In-Reply-To: <112335@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#issuecomment-774790448
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things that I didn't think about earlier.

 * Should the module get an `mkRemovedOptionModule`? 
 * Should the packages removed be aliased with a throw?

I'm not entirely sure whether we have a written policy about this. I personally think that any removed attribute should get aliased accordingly to the type of change. Same for modules.

Anyone else having opinions for/against?
