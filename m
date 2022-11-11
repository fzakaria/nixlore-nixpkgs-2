From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Fri, 11 Nov 2022 15:31:41 +0000
Message-ID: <175875.c1311828752@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1311828752
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bergkvist I've just made #200717 to fix trustme — the test that required pyopenssl had already been disabled but the derivation and test suite still required the dependency and import.
