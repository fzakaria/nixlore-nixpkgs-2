From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Wed, 18 Oct 2023 17:29:18 +0000
Message-ID: <260670.c1769013746@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1769013746
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I understand the problem and have an idea of how to test it. It's just a matter of time and priority. If you're interested in attempting this, I plan to `nixos/tests/lxd/container.nix`:

- add to the release configuration a simple service which will read a credential and write an output file with the data
- a check that will compare and verify the output file matches the original content
