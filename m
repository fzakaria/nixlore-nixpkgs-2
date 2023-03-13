From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: fix doc installation
Date: Mon, 13 Mar 2023 05:50:37 +0000
Message-ID: <220592.c1465553363@nixpkgs.nixlore.dev>
In-Reply-To: <220592@nixpkgs.nixlore.dev>
References: <220592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220592#issuecomment-1465553363
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vbgl good catch, thanks. Is a good alternative to check for `duneVersion` being 2 or 3?

`>= 2` should be fine right? Then we don't have to add another case for dune 4.
