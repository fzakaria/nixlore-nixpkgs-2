From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Fri, 20 Nov 2020 10:32:21 +0000
Message-ID: <95808.c731087352@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-731087352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another example of a niche impurity is the sane nixos module which adds a LD_LIBRARY_PATH to the environment of all users, where only 1 or 2 packages use it in practice:

https://github.com/NixOS/nixpkgs/blob/7e25b7113271cf80eb0f950da2e1aa7b382eb268/nixos/modules/services/hardware/sane.nix#L29-L32
