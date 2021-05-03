From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ulauncher throws an error on launch
Date: Mon, 03 May 2021 03:52:37 +0000
Message-ID: <119350.c831005702@nixpkgs.nixlore.dev>
In-Reply-To: <119350@nixpkgs.nixlore.dev>
References: <119350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119350#issuecomment-831005702
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the PR linked above. The issue is that the ulauncher package must be installed via `nix-env`, `nix profile`, `systemPackages`, or something similar. Using `nix-shell` does not work (for reasons explained in the patch). The PR both updates ulauncher and adds a note to explain what's going on to Nix users trying out the package.

I think it would be a good idea to create a NixOS module for Ulauncher. I might be able to do this after I finish exams in a couple weeks.
