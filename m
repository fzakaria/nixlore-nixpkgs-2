From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 100.0.4896.88 -> 100.0.4896.127
Date: Sun, 24 Apr 2022 14:00:12 +0000
Message-ID: <168794.c1107847558@nixpkgs.nixlore.dev>
In-Reply-To: <168794@nixpkgs.nixlore.dev>
References: <168794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168794#issuecomment-1107847558
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you invoke the script thru the maintainers/update.nix thing?

No, Chromium has its own scripts and the whole thing is intentionally not fully integrated into the usual update logic as "random" PRs often cause more work than they're worth (Chromium only needs active maintainers/testers or PRs for fixes and improvements).
