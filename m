From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.6.1 -> 0.6.2
Date: Mon, 24 Oct 2022 18:45:16 +0000
Message-ID: <197592.c1289448135@nixpkgs.nixlore.dev>
In-Reply-To: <197592@nixpkgs.nixlore.dev>
References: <197592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197592#issuecomment-1289448135
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra it has been failing since August 16th: https://hydra.nixos.org/build/187413170
This exact commit broke it, which is incidentally a version bump: https://github.com/NixOS/nixpkgs/blob/6c6409e965a6c883677be7b9d87a95fab6c3472e/pkgs/development/libraries/folly/default.nix
Feels like an upstream issue.
