From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding NixOS on Raspberry Pi 4 fails after commit 4014fb6
Date: Thu, 20 Jan 2022 22:01:40 +0000
Message-ID: <155925.c1017965041@nixpkgs.nixlore.dev>
In-Reply-To: <155925@nixpkgs.nixlore.dev>
References: <155925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155925#issuecomment-1017965041
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @ncfavier correctly pointed out: The configs were clashing and that was causing the issue. After fixing the configuration.nix (by removing the raspberryPi specific config) I'm now able to upgrade past commit 4014fb6 to unstable. So I'm closing the issue.

Thanks @samueldr @ncfavier for the support in solving this issue.
