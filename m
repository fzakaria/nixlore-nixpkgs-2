From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 1.1.0 -> 1.1.1
Date: Thu, 08 Sep 2022 14:59:28 +0000
Message-ID: <190147.c1240837907@nixpkgs.nixlore.dev>
In-Reply-To: <190147@nixpkgs.nixlore.dev>
References: <190147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190147#issuecomment-1240837907
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a more proper fix would be updating the package from 1.1.0 to 1.1.1. [The diff](https://github.com/qmk/qmk_cli/compare/1.1.0...1.1.1) is mostly a dependency change — `pyserial` is added, and `qmk-dotty-dict` is replaced by `dotty-dict` (that package [is already updated to 1.3.1](https://github.com/NixOS/nixpkgs/pull/181116)). Although the `gnumake` part would still need to be added.
