From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Sat, 31 Oct 2020 08:24:10 +0000
Message-ID: <99004.c719902561@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-719902561
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I drop the last commit (that updates node-packages.nix) even if it breaks `iosevka` on master in the meantime?

No, we can't break it directly on `master`. If there was an upcoming nodePackages `./generate.sh` update, it would have been appropriate to tell the updater to grab the commits from here and we'd close this PR.
