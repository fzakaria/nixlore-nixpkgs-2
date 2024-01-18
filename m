From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Thu, 18 Jan 2024 00:55:48 +0000
Message-ID: <257733.c1897575979@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1897575979
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I did three things :

- I chaged `buildCommand` to `buildPhase` as you suggested
- I put the changes in the correct commits
- I put `users.users.tachidesk.home = cfg.dataDir` back because the program `tachidesk-server` looks at `~/.local/Tachidesk` to write its setup. I let a comment not to forget what it's for
