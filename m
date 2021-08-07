From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Sat, 07 Aug 2021 08:42:50 +0000
Message-ID: <132633.c894625881@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-894625881
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for your other question, I use a flake system, where the main part comes from nixos-21.05 but I override some packages (for example element-desktop) from unstable, my currently used commits are
unstable: 439b1605227b8adb1357b55ce8529d541abbe9eb 
and the stable commit: ff1ea3a36c1dfafdf0490e0d144c5a0ed0891bb9
EDIT: I also tried now with the latest commit from master and the exact same thing happens, so I am most certain that it is unrelated to missing commits and more probably due to some edge case in my setup that I am not aware of.
