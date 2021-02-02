From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.3 -> 2.6.4
Date: Tue, 02 Feb 2021 10:30:07 +0000
Message-ID: <111627.c771536824@nixpkgs.nixlore.dev>
In-Reply-To: <111627@nixpkgs.nixlore.dev>
References: <111627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111627#issuecomment-771536824
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion deleted cache for `nixpkgs-review` and ran `nix-collect-garbage` and still error at patch failed. so looks like the build works if submodules are fetched and the hash corresponding to that is used, keepassxc executed too with these changed. should I update the PR with that change? or do you suggest any other approach to this?
