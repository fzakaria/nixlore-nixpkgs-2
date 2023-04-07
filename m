From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 01:36:37 +0000
Message-ID: <225054.c1499827476@nixpkgs.nixlore.dev>
In-Reply-To: <225054@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#issuecomment-1499827476
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this even possible? Nix is not supposed to access the internet while building ! In any case, I would commit the composer.lock file to ensure reproducibility...or there's something I misunderstood...?

If you supply an outputHash to a derivation, it can access the internet, that's how things like fetchFromGitHub or buildRustPackage work.
