From: "justinmoon" <justinmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 27 Oct 2022 20:51:00 +0000
Message-ID: <196133.c1294048720@nixpkgs.nixlore.dev>
In-Reply-To: <196133@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#issuecomment-1294048720
X-GitHub-Login: justinmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on aarch64. 

>  just try to run hello world project using flutter built from this branch.

Sorry, but how do I do this?

I ran `nix-shell -p flutter -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/pull/196133/head.tar.gz` and building empty project worked on Android emulator, but failed on iOS simulator with [this error](https://gist.github.com/justinmoon/bfd9c15dc7fc8fe78f1f80a440acbe96).

Did I do something wrong?
