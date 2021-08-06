From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge 32-bit bitbridge support
Date: Fri, 06 Aug 2021 21:45:27 +0000
Message-ID: <132935.c894534836@nixpkgs.nixlore.dev>
In-Reply-To: <132935@nixpkgs.nixlore.dev>
References: <132935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132935#issuecomment-894534836
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a lot of time trying to get this to work, but I couldn't find any way to specify both the 32bit and 64bit version of boost in a `multiStdenv` build because of https://github.com/NixOS/nixpkgs/issues/86131. There probably is a hacky way to work around it, but I couldn't find how. I decided to give up on it until #86131 is fixed, but I would be happy to accept a workaround if you find one.
