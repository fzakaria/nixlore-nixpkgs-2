From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 06 Jan 2022 11:57:38 +0000
Message-ID: <119132.c1006522263@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1006522263
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen hello and thanks for stepping up! I don't have much time these days for PRs this size, so if you want to open your PR please do not hesitate (although #119049 needs to be merged first, but I think there's no blocker).

I think I tried to go for the `mix2nix` approach but couldn't get it to work, but if it works now, that's great! The only comment I have about your commits is that I wouldn't remove the `package` option, since I find it useful for overrides and testing Mobilizon updates before pushing PRs to nixpkgs.
