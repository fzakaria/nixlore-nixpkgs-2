From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.10.1 -> unstable-2021-10-17
Date: Sun, 17 Oct 2021 17:59:18 +0000
Message-ID: <141976.c945167954@nixpkgs.nixlore.dev>
In-Reply-To: <141976@nixpkgs.nixlore.dev>
References: <141976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141976#issuecomment-945167954
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't the path be possible to fix by just doing a `substituteInPlace` on the generated desktop file? My main concern is that changing the package version to 2021-10-17 will effectively freeze the installed version for people who still use imperative package installs, i.e., `nix-env -u` will not do any upgrade of flameshot if this package in the future goes back to a release version such as 0.11 or whatever.
