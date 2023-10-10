From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Tue, 10 Oct 2023 11:18:21 +0000
Message-ID: <259797.r1667354879@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#pullrequestreview-1667354879
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not super happy about changing the behavior, but considering the `nixpkgs.config` checks works better after this, I'm confident that it's an improvement.

Reviewed-by: roberth <roberth@users.noreply.github.com>
