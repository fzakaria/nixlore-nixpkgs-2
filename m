From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] self-deploy: Prevent infinite reboot loop
Date: Tue, 05 Apr 2022 08:52:20 +0000
Message-ID: <167240.c1088440973@nixpkgs.nixlore.dev>
In-Reply-To: <167240@nixpkgs.nixlore.dev>
References: <167240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167240#issuecomment-1088440973
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test?

You can borrow some tricks from the nixops test, like importing `cd-dvd/channel.nix` to supply nixpkgs sources and `allDrvOutputs` to make sure all dependencies are available in the sandbox.
For git it seems that a local repository should work.
