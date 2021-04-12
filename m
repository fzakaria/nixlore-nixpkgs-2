From: "lycheese" <lycheese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 12 Apr 2021 19:19:25 +0000
Message-ID: <119029.c818069389@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818069389
X-GitHub-Login: lycheese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still the same.
Output of `nix-shell --pure -p nextcloud-client --run nextcloud`:
```
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/run/user/1000/runtime-lycheese'
/tmp/nix-shell-1814-0/rc: line 1:  3909 Segmentation fault      (core dumped) nextcloud
```

But if it works on your end, it must be something in my config. Not sure what could cause this though. Is there a way to prevent a nix-shell from accessing /run? Or force rebuilding of all dependencies?
