From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWithPackages: Rely on package.el for autoloads
Date: Wed, 13 Jul 2022 15:32:13 +0000
Message-ID: <181174.c1183372821@nixpkgs.nixlore.dev>
In-Reply-To: <181174@nixpkgs.nixlore.dev>
References: <181174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181174#issuecomment-1183372821
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of this.

In my initial PR https://github.com/NixOS/nixpkgs/pull/168954, I was showing which command works with the the code and not before. There, I was using the `-Q` flag of emacs instead of reseting the HOME variable to a new empty path. The flag disables the use of `package.el` and therefore the builtin autoload feature was not used, and I expected that no such feature exists and therefore I implemented my own attempt.

So it is better to remove that code and use the `package.el` version instead. Thank you for getting to the bottom of this and sorry that I caused this trouble. At least I learned a little bit about the emacs init system 😶.


Notify Maintainer: @adisbladis
