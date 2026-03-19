From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild offline
Date: Thu, 19 Mar 2026 16:23:08 +0000
Message-ID: <151548.c4091431624@nixpkgs.nixlore.dev>
In-Reply-To: <151548@nixpkgs.nixlore.dev>
References: <151548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151548#issuecomment-4091431624
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this behavior right now.
Even though the flake.lock didn't change nix is trying to download something and fails as seen in Krunotium's comment. Even when using the `--offline` flag.
