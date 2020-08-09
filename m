From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sun, 09 Aug 2020 09:28:43 +0000
Message-ID: <94891.c671029425@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#issuecomment-671029425
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command `sudo nix-build -A spago.passthru.tests --option sandbox relaxed` (located in the comments of `update.sh`) fails for me with the same error I mentioned above due to `default.nix` having some dependencies.

```sh
error: cannot auto-call a function that has an argument without a default value ('haskell')
```
