From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix cross compilation from darwin
Date: Wed, 20 Apr 2022 04:09:07 +0000
Message-ID: <169345.c1103450635@nixpkgs.nixlore.dev>
In-Reply-To: <169345@nixpkgs.nixlore.dev>
References: <169345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169345#issuecomment-1103450635
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, seems like it doesn't trigger as many rebuilds as I thought.

Fortunately it only affects cross, so very few rebuilds.

Hydra evaluation to see the effects: https://hydra.nixos.org/eval/1756673
