From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Sat, 04 Feb 2023 09:08:01 +0000
Message-ID: <212086.c1416704014@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1416704014
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now fixed by https://github.com/NixOS/nixpkgs/pull/214265. You can see here if it already is in the unstable channel: https://nixpk.gs/pr-tracker.html?pr=214265

@hyperfekt marking an insecure package as such sounds reasonable. Not sure if kernel packages are somehow special here. Do you want to create a PR? (or someone else?)
