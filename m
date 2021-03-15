From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On aarch64-linux, any hackage package which isn't available on all platforms is unsupported
Date: Mon, 15 Mar 2021 01:09:28 +0000
Message-ID: <116095.c799024390@nixpkgs.nixlore.dev>
In-Reply-To: <116095@nixpkgs.nixlore.dev>
References: <116095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116095#issuecomment-799024390
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 maybe you could take a look in https://github.com/NixOS/cabal2nix to figure out where this implicit list `[ armv7l-linux i686-linux x86_64-linux x86_64-darwin ]` comes from, and add `aarch64-linux` to it?
