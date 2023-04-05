From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-enter cannot be used reliably
Date: Wed, 05 Apr 2023 16:55:44 +0000
Message-ID: <224830.c1497825863@nixpkgs.nixlore.dev>
In-Reply-To: <224830@nixpkgs.nixlore.dev>
References: <224830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224830#issuecomment-1497825863
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, while the bug in my opinion is not caused by nixos-enter, there is a way to modify nixos-enter that works around the issue. The patch for that can be found in https://github.com/NixOS/nix/issues/7602 . I'm happy to make a PR with that patch if desired.
