From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 29 Jan 2021 19:35:37 +0000
Message-ID: <110615.c770006404@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-770006404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work. We do something similar in fwupd (copy the data to `passthu` and then check consistency in `passthru.tests`): https://github.com/NixOS/nixpkgs/blob/aa48e205a2e0516ff4b96c79eeb666aaaccd418c/pkgs/os-specific/linux/firmware/fwupd/default.nix#L275-L330
