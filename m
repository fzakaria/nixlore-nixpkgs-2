From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 09 Dec 2021 11:08:01 +0000
Message-ID: <104457.c989751442@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-989751442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `lei-auto-watch.t` still fails:
```
t/init.t ..................... ok
t/ipc.t ...................... ok
t/kqnotify.t ................. skipped: KQNotify is only for *BSD systems
t/lei-auto-watch.t ........... 3/? Bailout called.  Further testing stopped:  expected 1 file []
FAILED--Further testing stopped: expected 1 file []
make: *** [Makefile:1207: test_dynamic] Error 255
builder for '/nix/store/67ncxrx4maxsjnc5yd0b6sn7mbqbbb9m-perl5.34.0-public-inbox-1.7.0.drv' failed with exit code 2
error: build of '/nix/store/67ncxrx4maxsjnc5yd0b6sn7mbqbbb9m-perl5.34.0-public-inbox-1.7.0.drv' failed
```
