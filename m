From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Tue, 08 Sep 2020 22:23:47 +0000
Message-ID: <95114.c689167739@nixpkgs.nixlore.dev>
In-Reply-To: <95114@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#issuecomment-689167739
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos (tested 10.14), this has a slight quirk...

https://user-images.githubusercontent.com/807447/92533255-fa96f700-f229-11ea-9159-f2faa1e8f9f8.png

It's far from a showstopper and I wouldn't know where to start fixing it.

But ~I like this - think it's nearly merge-o-clock?~ Hold on, my `inkscape-with-extensions` doesn't have links to the hexmap files in its extensions directory, on both linux and macos. And sure enough, I can't see an entry in the extensions menu.

Also, could you not have used `symlinkJoin` from `pkgs/build-support/trivial-builders.nix` instead of writing your own linking loop?
