From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: 3.36.4 -> 3.36.5
Date: Wed, 19 Aug 2020 18:50:32 +0000
Message-ID: <95474.c676599174@nixpkgs.nixlore.dev>
In-Reply-To: <95474@nixpkgs.nixlore.dev>
References: <95474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95474#issuecomment-676599174
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is probably just a bit flaky (IIRC that's been an issue a while). Tested on `channels/nixos-unstable` and have gotten failures and success. 

The failure on hydra indicates that the dbus session might not be up yet? We probably need a better way to wait for gnome-shell to be properly set up.

Doing some digging now.
