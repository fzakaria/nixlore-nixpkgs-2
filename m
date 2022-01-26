From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 20:46:52 +0000
Message-ID: <156648.c1022588284@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#issuecomment-1022588284
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobrik 

> As I mentioned before ([#147376 (comment)](https://github.com/NixOS/nixpkgs/pull/147376#issuecomment-981226882)), it would be really good to avoid merging version bumps that do not build at all.

We need to give core maintainers an easy way to test things across our supported platforms. I test on `x86_64-linux` and `aarch64-linux`. I can only test the latter because of the community AArch64 box.

I have no way of testing packages on Darwin and suggest users who care about Darwin coordinate to create `aarch64-darwin` and `x86_64-darwin` community boxes.

> I bisected the bad commit to this:
> 
>     * [NixOS/nix@d62a939](https://github.com/NixOS/nix/commit/d62a9390fcdc0f9e4971e5fab2f667567237b252)

Probably worth reporting [`upstream`](https://github.com/NixOS/nix/issues) so it gets looked at.
