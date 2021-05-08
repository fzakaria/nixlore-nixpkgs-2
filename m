From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages: move platform specific overrides into own configuration files
Date: Sat, 08 May 2021 14:32:51 +0000
Message-ID: <122186.c835385599@nixpkgs.nixlore.dev>
In-Reply-To: <122186@nixpkgs.nixlore.dev>
References: <122186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122186#issuecomment-835385599
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks sensible at a first glance. I just hope that the extension plumbing code is really operationally equivalent …

This can be tested by running something like `nix-instantiate --expr `(import ./. { system = /*...*/; }).haskellPackages`, before and after the change and checking for any differences in the reported list of drvs.
