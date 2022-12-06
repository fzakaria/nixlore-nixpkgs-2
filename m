From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: remove reference to deltachat-desktop in overrides
Date: Tue, 06 Dec 2022 13:03:50 +0000
Message-ID: <204776.c1339301435@nixpkgs.nixlore.dev>
In-Reply-To: <204776@nixpkgs.nixlore.dev>
References: <204776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204776#issuecomment-1339301435
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [hunk](https://github.com/NixOS/nixpkgs/commit/6d43ede855855f94b79d4194388e03a45ac0b7ee#diff-9388697b10937594885d71791491e681da1807310617ed9ad03927f9776cb309) removes `deltachat-desktop` from `node-packages.json`. I was basically set up to fail, that's what I'm saying. Everyone running `./generate.sh` after this commit would have triggered this. And ofBorg didn't catch it either. Annoying.
