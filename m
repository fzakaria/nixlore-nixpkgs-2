From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sat, 09 Sep 2023 13:54:03 +0000
Message-ID: <242539.c1712517400@nixpkgs.nixlore.dev>
In-Reply-To: <242539@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#issuecomment-1712517400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I like this! A few comments:

If no `--flake` argument is given, and in my case there is no `/etc/nixos` directory, and my system's flake is located in a non trivial path, I get into a repl, and no nice "message of the day" is presented. Would it be possible to fix that?

In [this issue discussion](https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556761770), I wrote to myself and to others how to test someone else's configuration, and possibly with a specific nixpkgs branch - to test whether module changes etc... Would it be possible to add an argument to `nixos-rebuild repl` that will enable using a specific nixpkgs for instance? or a file such as `raito.nix` as mentioned in that comment?
