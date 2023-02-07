From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 07 Feb 2023 17:06:14 +0000
Message-ID: <209099.c1421117600@nixpkgs.nixlore.dev>
In-Reply-To: <209099@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#issuecomment-1421117600
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk @roberth I'm now working on https://github.com/NixOS/nix/pull/7735 to have better Nix testing support in the future. For now I removed the more hacky property tests from this PR so it's not [blocked on that](https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069177623), there's still unit tests in any case.

I also rebased this PR after the merge of #208887, to me this PR looks good like this
