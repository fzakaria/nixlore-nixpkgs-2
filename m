From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: add package option
Date: Wed, 14 Dec 2022 21:55:03 +0000
Message-ID: <205895.c1352260877@nixpkgs.nixlore.dev>
In-Reply-To: <205895@nixpkgs.nixlore.dev>
References: <205895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205895#issuecomment-1352260877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is using an overlay not sufficient?

Overlays require to re-import nixpkgs, which makes evaluation more expensive when evaluating multiple hosts.
