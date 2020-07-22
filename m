From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: allow modSha256
Date: Wed, 22 Jul 2020 07:02:52 +0000
Message-ID: <93624.c662281230@nixpkgs.nixlore.dev>
In-Reply-To: <93624@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624#issuecomment-662281230
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc ...

We should see about getting a @NixOS/golang

> So this is basically the opposite of #93513

Yeah. 

I want to get rid of `modSha256` but until `runVend` or some other alternative works properly we may as well just use what we know works.
