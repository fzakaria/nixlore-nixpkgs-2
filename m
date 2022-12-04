From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Sun, 04 Dec 2022 04:38:30 +0000
Message-ID: <189804.c1336319691@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1336319691
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the verbosity level was enough to pass my simple reproduction so I opened [a PR](https://github.com/NixOS/nixpkgs/pull/204119), but not enough to build my vim configuration (oops). Here's a [build log](https://gist.github.com/thefloweringash/9e8e3fa54798508ace1b685aae59a604) with the debugging changes from https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1250332129 in case it's helpful.
