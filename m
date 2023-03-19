From: "rodrum" <rodrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Sun, 19 Mar 2023 19:31:17 +0000
Message-ID: <220607.c1475374694@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1475374694
X-GitHub-Login: rodrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I'm sorry I couldn't test this until today. After updating with `nix-channel --update` inside the docker container, and doing `nix-env -iA nixpkgs.python39Packages.cartopy`, I got a different error:

https://gist.github.com/rodrum/9bb3fa21117afaf9eb80d4e9eff88eac
