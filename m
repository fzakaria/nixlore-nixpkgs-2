From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: add ruby-3.2
Date: Fri, 13 Jan 2023 16:30:36 +0000
Message-ID: <210252.c1382089959@nixpkgs.nixlore.dev>
In-Reply-To: <210252@nixpkgs.nixlore.dev>
References: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252#issuecomment-1382089959
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just stumpled over [Add support for Ruby 3.2 YJIT](https://github.com/bobvanderlinden/nixpkgs-ruby/commit/6d63f96bed170a2e24918dd5e4d0ba159b03b153)
> where  [bobvanderlinden](https://github.com/bobvanderlinden/nixpkgs-ruby/commits?author=bobvanderlinden) seems to have solved porting ruby to 3.2.0. Also to enable YJIT one needs rustc.
> Thanks for your guys bringing ruby 3.2 to nixos!

That's great news, thanks for the heads up. I tested out his derivation and it works perfectly, so whenever I have some time I'll pull the relevant parts over to nixpkgs. Though maybe nixpkgs-ruby is a better source for actual projects...
