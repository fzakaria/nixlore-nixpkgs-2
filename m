From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passphrase2pgp: 1.2.1 -> 1.3.0, add check
Date: Sat, 25 Mar 2023 22:23:08 +0000
Message-ID: <223114.c1483935810@nixpkgs.nixlore.dev>
In-Reply-To: <223114@nixpkgs.nixlore.dev>
References: <223114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223114#issuecomment-1483935810
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can automate future bumps by using `nix-update-script` ([example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/cbonsai/default.nix#L20))

I tested it locally, just adding that snippet would automate the diff of this PR, you wouldn't even need to submit it, just review, see if it works and approve if yes.
