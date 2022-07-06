From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Wed, 06 Jul 2022 15:36:33 +0000
Message-ID: <179027.c1176372954@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1176372954
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream said no, so lets just stick with `TERM=dumb ninja`

> as soon as someone depends ninja doing what it does we'd have to patch that as well. (unlikely, but possible!)

yes. its not a bug, its a feature

when people call ninja directly in buildPhase, they will have to use `TERM=dumb ninja` too
