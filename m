From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopenssl: mark broken on aarch64-darwin
Date: Wed, 11 May 2022 16:47:15 +0000
Message-ID: <172397.c1124009239@nixpkgs.nixlore.dev>
In-Reply-To: <172397@nixpkgs.nixlore.dev>
References: <172397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172397#issuecomment-1124009239
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobrik one direction to look in is to stub out the callbacks with assertions, making it very clear that it's related to that issue when it fails. Such a patchset will require maintenance though, so it's not ideal. Maybe upstream will even accept something like that? Would be useful to be able to backtrack easily instead of having weird crashes.
