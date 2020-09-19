From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 14:53:46 +0000
Message-ID: <89731.c695229851@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695229851
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's true @doronbehar.  And when we later replace the explicit `jdk8` with `jdk` or `jdk_lts`, then that replacement will be done in the package's nix expression, meaning again the maintainer will notice (and anyone hunting down the source of a regression will find it more easily).  So I guess I do have an opinion ... :)

All that being said, I don't want to make you rework what you've already done -- it's definitely an improvement over the status quo!
