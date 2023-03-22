From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cinnamon updates 2023-03-22
Date: Wed, 22 Mar 2023 01:34:29 +0000
Message-ID: <222449.c1478802294@nixpkgs.nixlore.dev>
In-Reply-To: <222449@nixpkgs.nixlore.dev>
References: <222449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222449#issuecomment-1478802294
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test [failure](https://logs.nix.ci/?attempt_id=1b2a4e98-fbe7-4f33-ade4-e9a22c6402e6&key=nixos%2Fnixpkgs.222449) is https://github.com/NixOS/nixpkgs/pull/222258 probably?

Edit: Saw some `curl: (67) Access denied: 530`, edited the above comment to re-try.
Edit 2: Now it's webkitgtk using too much RAM, I will be back when this is built on hydra.
Edit 3: All good this time.
