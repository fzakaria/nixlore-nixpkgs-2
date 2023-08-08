From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openttd: add some missing dependencies
Date: Tue, 08 Aug 2023 05:30:55 +0000
Message-ID: <247671.c1668934114@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671#issuecomment-1668934114
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz oh I think I know what's the difference, I'm running cmake directly in an impure shell, must be getting dependencies from the environment. and then I skimmed over it looking for Yellow errors when I ported to nixpkgs, I suspect dependencies dependencies don't really matter for compiling/linking, just at run time, can't hurt to include though.
