From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Thu, 08 Jun 2023 12:59:30 +0000
Message-ID: <236560.c1582537225@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-1582537225
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs [bisection](https://github.com/timokau/nix-bisect). The changes to `util-linux` should be fine, as the package [had been working](https://hydra.nixos.org/job/nixpkgs/trunk/util-linux.aarch64-darwin) for about a week before the build failure occurred.
