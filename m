From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llpp
Date: Fri, 13 Oct 2023 21:47:26 +0000
Message-ID: <260888.c1762265258@nixpkgs.nixlore.dev>
In-Reply-To: <260888@nixpkgs.nixlore.dev>
References: <260888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260888#issuecomment-1762265258
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use this package, but I looked into it because why not I guess

It looks like it builds if you bump the AUR patch to the latest one but only if you also include #237199 (which fixes a derivation bug but was reverted because other packages in nixpkgs have workarounds that stopped working when the bug was fixed....)
