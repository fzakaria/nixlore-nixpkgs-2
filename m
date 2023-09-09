From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Sat, 09 Sep 2023 16:09:42 +0000
Message-ID: <253605.c1712545251@nixpkgs.nixlore.dev>
In-Reply-To: <253605@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#issuecomment-1712545251
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn that was delicate!

Checked that `nix run github:Mic92#nix-update -- gotify-server` works, and pushed that update commit. I noticed that the `offlineCache` hash didn't update, and indeed, upstream's `ui/yarn.lock` file didn't change in a year. I hope the observation that the `offlineCache` hash shouldn't change in this update is correct. I will merge when CI is green.
