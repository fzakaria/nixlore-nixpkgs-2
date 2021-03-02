From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Tue, 02 Mar 2021 06:39:26 +0000
Message-ID: <110474.c788656931@nixpkgs.nixlore.dev>
In-Reply-To: <110474@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#issuecomment-788656931
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `fish` as a `checkInput` to `python3Packages.virtualenv` means that everything that touches `fish` becomes a mass-rebuild for everything that depends on `python3Packages.virtualenv`. I've opened https://github.com/NixOS/nixpkgs/pull/114809 to remove this dependency.
