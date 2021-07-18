From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Only add `_file`-key if position of `args.modules` is actually know to the evaluator
Date: Sun, 18 Jul 2021 21:39:09 +0000
Message-ID: <130570.c882119983@nixpkgs.nixlore.dev>
In-Reply-To: <130570@nixpkgs.nixlore.dev>
References: <130570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130570#issuecomment-882119983
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Right now I am building a config that takes a really long time (for some reason webkitgtk has to compile :/) so right now I cannot test it but just by looking to the files I'm pretty sure it'll work flawlessly!

Doesn't that mean that everything evaluates fine and thus the issue is solved for you? :)
