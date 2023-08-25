From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Fri, 25 Aug 2023 05:04:55 +0000
Message-ID: <198668.c1692763396@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1692763396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As linked from the [second post here](#issuecomment-1302633236), load average regulation used to be there and that route was refused.  Lots of past discussions can be found through that link.  It's difficult to do scheduling well, as build systems of the package inside vary a lot and sometimes they're hard to control (even if you'd use stuff like cgroups).
