From: "MichaelBrunn3r" <MichaelBrunn3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Thu, 18 Jan 2024 15:12:22 +0000
Message-ID: <258995.c1898668178@nixpkgs.nixlore.dev>
In-Reply-To: <258995@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#issuecomment-1898668178
X-GitHub-Login: MichaelBrunn3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build --expr '(import ./. {}).oreo-cursors-plus.override {cursorsConf = "test = #123456"}'` to test building with an overriden `cursorsConf`.
Still works 👍
