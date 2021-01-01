From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pillow: Add libxcb support, convert to generic; pythonPackages.pillow-simd: Init at 7.0.0.post3
Date: Fri, 01 Jan 2021 05:00:48 +0000
Message-ID: <108098.c753255520@nixpkgs.nixlore.dev>
In-Reply-To: <108098@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098#issuecomment-753255520
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is intended to be compatible with upstream, I can't help but wonder if a generic.nix-approach would be better to avoid duplicating the package specification between pillow and pillow-simd, but that's probably more a question for the pillow maintainers, since it pushes maintenance onto them a bit.
