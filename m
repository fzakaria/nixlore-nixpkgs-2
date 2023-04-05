From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: Remove unicode from message
Date: Wed, 05 Apr 2023 11:12:15 +0000
Message-ID: <224746.c1497313628@nixpkgs.nixlore.dev>
In-Reply-To: <224746@nixpkgs.nixlore.dev>
References: <224746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224746#issuecomment-1497313628
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What repos are those

I use `update.nix` in my personal repos and do not want ugly “pretend arrows” there.

`CONTRIBUTING.md` is not a formal specification and commit messages are not written in a formal language. The only requirement is that the commit messages roughly match the described shape and Unicode arrows do just fine in that regard. That is why they are generally accepted and any tool that wants to attempt to parse historic commit messages will quickly discover that it needs to support them.
