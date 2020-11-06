From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 09:34:46 +0000
Message-ID: <102764.c722979035@nixpkgs.nixlore.dev>
In-Reply-To: <102764@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#issuecomment-722979035
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One big change that I made after the reviews: `pypass` used a lot of command-line tools like `gpg`, `grep`, `git` etc. I now patched these so that the commands are replaced with full nix-store paths to the executables.
