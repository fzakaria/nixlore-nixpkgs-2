From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Thu, 10 Nov 2022 21:01:51 +0000
Message-ID: <198668.c1310888482@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1310888482
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While updating my 32 bit machine I was doing a lot of rebuilding on a less obsolete 64 bit build machine and along the way tested the performance of different max-jobs options. Having it set to 2 increased the total rebuild speed by about 50% over it being set to 1.

It's extremely unlikely someone would be running Nixos on a single core machine these days and if someone is rebuilding it's safe to assume that they would want max performance. Thus I think that 2 is probably the good safe default and maybe you could argue for 4 these days.
