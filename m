From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 13:13:41 +0000
Message-ID: <161221.r888635175@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#pullrequestreview-888635175
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for packaging this, it's handy to have a well-known benchmark available! The PR is going to need some changes though:

Formatting is all over the place. Nix uses two spaces of indentation per indent level and everything between a pair of braces or parentheses is indented if it does not fit on a single line.

The commit messages look like you misunderstood the template in the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) - the `( a | b )` means it should be just either `a` or `b`, as you can see in the examples below. The `nixos/foo: ...` messages are for NixOS configuration modules (this PR is not touching any of those) whereas the `foo: ...` messages are for packages like this.

Please squash your commits so there is one commit adding you to the maintainer list (you can just use `maintainers: add BarinovMaxim` as the commit message for that) and one commit adding the package: `unigine_heaven: init at 4.0`
