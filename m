From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhdhomerun: git -> 20200521
Date: Thu, 30 Jul 2020 15:44:03 +0000
Message-ID: <93671.c666471471@nixpkgs.nixlore.dev>
In-Reply-To: <93671@nixpkgs.nixlore.dev>
References: <93671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93671#issuecomment-666471471
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest asking in #nixos @ freenode if there is any Darwin user that could help out by building the package. Basically it should be sufficient to run
```console
$ nix run nixpkgs.nix-review --command nix-review pr 93671
```
in a Nixpkgs checkout
