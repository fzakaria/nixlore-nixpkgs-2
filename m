From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix stripping
Date: Thu, 20 Jul 2023 18:08:23 +0000
Message-ID: <244449.c1644371359@nixpkgs.nixlore.dev>
In-Reply-To: <244449@nixpkgs.nixlore.dev>
References: <244449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244449#issuecomment-1644371359
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > was not noticed because it was failing silently
> 
> Got that fixed already? We should really make this an hard error

https://github.com/NixOS/nixpkgs/pull/207101 made it error as a side effect, but with a confusing error message.

I'll add checking and a better error message to https://github.com/NixOS/nixpkgs/pull/244400
