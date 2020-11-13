From: "wescande" <wescande@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android 11 AOSP on nixos
Date: Fri, 13 Nov 2020 08:54:51 +0000
Message-ID: <103648.c726634538@nixpkgs.nixlore.dev>
In-Reply-To: <103648@nixpkgs.nixlore.dev>
References: <103648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103648#issuecomment-726634538
X-GitHub-Login: wescande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this ninja option. Thanks ! It way cleaner than what i did.
I will put `export ALLOW_NINJA_ENV=true` it my android FHS, but **it could be something nice to add to the example [fhs](https://nixos.wiki/wiki/Android#Building_Android_on_NixOS) on nixos Wiki**. Does someone know who trigger to do so ?

I am aware of the Robotnix existence since i start searching for this issue, but i do not know how it work with local source tree, as I need to do heavy modification in multiple android repo(test it, build some debug code...).
Is there any possibility with Robotnix to do something like this `nix-build ./default.nix --build_tree [PATH]`?
