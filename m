From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 12.0.0 -> 12.1.1
Date: Wed, 20 Sep 2023 10:45:22 +0000
Message-ID: <246700.r1635329832@nixpkgs.nixlore.dev>
In-Reply-To: <246700@nixpkgs.nixlore.dev>
References: <246700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246700#pullrequestreview-1635329832
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

all seems to be working now:
- deployed `kiwix-serve` (from package `kiwix-tools`), serving the wikipedia mirror
- launched `kiwix-desktop` (from package `kiwix`), downloaded the Arch wiki, and browsed it locally all in the app

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
