From: "slinlee" <slinlee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhs: remove chromium requirement on darwin
Date: Sat, 11 Mar 2023 19:27:09 +0000
Message-ID: <220528.c1464992104@nixpkgs.nixlore.dev>
In-Reply-To: <220528@nixpkgs.nixlore.dev>
References: <220528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220528#issuecomment-1464992104
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maaslalani - I am trying to add an automated test for the package. It does fine at creating a new demo.tape.

Right now it's hanging when trying to run `vhs < demo.tape` . It gets to the step before `Type echo 'Welcome to VHS!'` and seems to get stuck. Is there a verbose or debugging mode to see why it might be getting stuck?

It works fine when I run the built binary manually.

edit: this is all on Linux + nix, btw.
