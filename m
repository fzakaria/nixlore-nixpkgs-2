From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.0 -> 1.66.1
Date: Sat, 14 Jan 2023 04:49:42 +0000
Message-ID: <210139.c1382661002@nixpkgs.nixlore.dev>
In-Reply-To: <210139@nixpkgs.nixlore.dev>
References: <210139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210139#issuecomment-1382661002
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hook up the dependencies

any ideas why `cargoPatches` wouldn't work

> zero breaking changes

I don't think that's true, there has been a handful a breakages fixed by @tjni:
https://github.com/NixOS/nixpkgs/pulls?q=fix+rust+1.65
https://github.com/NixOS/nixpkgs/pull/207451

but still if we have to do the dependencies wizardry, I would prefer to backport this and the other fixes to 22.11 instead
