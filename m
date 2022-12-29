From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Thu, 29 Dec 2022 04:01:18 +0000
Message-ID: <134952.c1367056358@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-1367056358
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mawalu that config looks correct to me. You may be running into another issue i found when deploying to aarch64 on x86 hosts https://github.com/NixOS/nixpkgs/issues/177873.

Workaround is to add `--fast` to your `nixos-rebuild` command to bypass some flake smarts.
