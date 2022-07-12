From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 12 Jul 2022 01:22:44 +0000
Message-ID: <178258.c1181209078@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1181209078
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to describe the above process in a nix file?

Yes, it is. You should fetch the file, via some `fetch???` function, and "manually" copy the file to the desired location. Below is an example:

https://github.com/NixOS/nixpkgs/blob/d632b9657c7dd5c994e5cdf0bc71cb016f63efa1/pkgs/desktops/arcan/arcan/default.nix#L120

Even better, you can create a new package `cpm: init at ???` and then use it as an input of your expression.
