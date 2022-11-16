From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Wed, 16 Nov 2022 03:44:54 +0000
Message-ID: <201345.c1316281460@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1316281460
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can take the same approach I took at the home-manager module.
I mean adding `--rcfile=/path/to/rcfile` argument to `source ble.sh`.

https://github.com/nix-community/home-manager/blob/9e8d03d4d4d728c8128328f62c04209d7a6e1ae3/modules/programs/blesh.nix#L111-L118


@SuperSandro2000 Are you suggesting not to add any config options other than `programs.bash.blesh.extraConfig`?
