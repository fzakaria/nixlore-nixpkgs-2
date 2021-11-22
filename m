From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Add moduleType parameter
Date: Mon, 22 Nov 2021 16:17:14 +0000
Message-ID: <147000.c975688396@nixpkgs.nixlore.dev>
In-Reply-To: <147000@nixpkgs.nixlore.dev>
References: <147000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147000#issuecomment-975688396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the only thing I have a slight worry about is name clashes in the module argument namespace. I don't think it's a big problem though

I've thought about that too. `type` certainly wasn't specific enough, unlike in the `evalModules` output. `moduleType` wasn't used in Nixpkgs and I don't expect out-of-tree modules to use it either.
