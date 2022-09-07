From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: disable static linking for Go packages
Date: Wed, 07 Sep 2022 08:03:39 +0000
Message-ID: <190034.c1239048818@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034#issuecomment-1239048818
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I don't really have an opinion on this. I don't see much benefit from it but I don't object to merging it. These flags may have been added for reason(s) (valid or not) but we can't really stop them from being re-added or added in other packages.

https://github.com/NixOS/nixpkgs/issues/77591 has some detail on what `pkgsStatic` for `go` would look like but I'd doubt that'll be resolved anytime soon, we need to have better handling of ldflags|tags|buildFlags* and so forth first.

@NixOS/golang Any thoughts on this?
