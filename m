From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LanguageTool builder fails with exit code 141
Date: Sat, 29 Oct 2022 17:03:59 +0000
Message-ID: <197785.c1295903330@nixpkgs.nixlore.dev>
In-Reply-To: <197785@nixpkgs.nixlore.dev>
References: <197785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197785#issuecomment-1295903330
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds successfully on my system

Yes, thanks to a comment on another issue I noticed that some paths in my Nix Store went corrupted as a result of an unexpected shutdown that occurred during a download, causing this error.

I managed to solve the problem by running `sudo nix-store --verify --check-contents --repair`, so I think that I can close this issue.

The next time I will check for corruptions before opening a ticket.

Thank you very much for your reply!
