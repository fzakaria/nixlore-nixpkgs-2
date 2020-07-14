From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo update request.can't use FOLLOW and NOFOLLOW on security.sudo
Date: Tue, 14 Jul 2020 09:27:28 +0000
Message-ID: <93090.c658076210@nixpkgs.nixlore.dev>
In-Reply-To: <93090@nixpkgs.nixlore.dev>
References: <93090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93090#issuecomment-658076210
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I can make a package update for you if you mean that feature will be present in the latest release... but you will have access to it at first only if you are using nixpkgs unstable.

Edit: Done. Opened this pull request: https://github.com/NixOS/nixpkgs/pull/93100
You could test it with: `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93100"`
