From: "nanzhong" <nanzhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs on macOS 13.4 (aarch64-darwin)
Date: Sun, 18 Jun 2023 00:59:36 +0000
Message-ID: <238087.c1595913205@nixpkgs.nixlore.dev>
In-Reply-To: <238087@nixpkgs.nixlore.dev>
References: <238087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238087#issuecomment-1595913205
X-GitHub-Login: nanzhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some more time to debug this and I've discovered that the reason for this failure is actually `auto-allocate-uids`. I'm not familiar enough with nix or that experimental feature to have a sense for why the would cause this type of build issue, but leaving it here for posterity if anyone else runs into this issue.
