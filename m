From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 13:10:49 +0000
Message-ID: <123896.c846406344@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-846406344
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I've added the option to define multiple instances of pantalaimon. With the `headless` option enabled pantalaimon is compatible with bots (like mjolnir) and when the option is disabled a systemd-user service is available.

I've tested both variants (headless "bot" mode with mjolnir and the regular mode on my laptop with fractal as a client). Fractal was able to display messages in encrypted rooms. Verification with `panctl` worked out of the box.

When enabling pantalaimon in mjolnir, a new pantalaimon instance "mjolnir" is created and configured for headless-mode.
