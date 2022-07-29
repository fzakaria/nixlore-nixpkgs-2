From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Fri, 29 Jul 2022 22:03:12 +0000
Message-ID: <183520.c1199973932@nixpkgs.nixlore.dev>
In-Reply-To: <183520@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#issuecomment-1199973932
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we set a default hash type so `vendorHash = "";` doesn't do this: `error: empty hash requires explicit hash type`?
> 
> Is something like [45f457a](https://github.com/NixOS/nixpkgs/commit/45f457a75a3f1d10b3cdff2e01cd263b559262e8) what you had in mind?

Yes, that works.
