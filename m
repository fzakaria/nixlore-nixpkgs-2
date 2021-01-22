From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/usbguard: init
Date: Fri, 22 Jan 2021 01:34:18 +0000
Message-ID: <110389.r573871563@nixpkgs.nixlore.dev>
In-Reply-To: <110389@nixpkgs.nixlore.dev>
References: <110389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110389#pullrequestreview-573871563
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested via `nix-build nixos/tests/usbguard.nix`, looks good!

Could you add `passthru.tests = nixosTests.usbguard;` to `pkgs/os-specific/linux/usbguard/default.nix` as well?
