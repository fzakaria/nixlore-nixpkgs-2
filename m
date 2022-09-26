From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: use installed package files as default for `--web`
Date: Mon, 26 Sep 2022 02:10:01 +0000
Message-ID: <188897.c1257381961@nixpkgs.nixlore.dev>
In-Reply-To: <188897@nixpkgs.nixlore.dev>
References: <188897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188897#issuecomment-1257381961
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres You approved #153540 which added novnc, you might be an appropriate second reviewer for this PR, which is a quality of life improvement over the current packaging.
> 
> 
> 
> I've realized that this is technically a breaking change, I think, as if someone is relying on the behaviour of searching the CWD, it will fail them. Should I add to the release notes?

Maybe, but I don't think it really make sense unless it is for some development purposes.  We use this package mainly for its static content and serving thru nginx. That's why I didn't bother with that behavior at first. FYI
