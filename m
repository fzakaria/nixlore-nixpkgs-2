From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 1.12.2 -> 2.0.0, yyjson: init at 0.7.0
Date: Sat, 19 Aug 2023 03:23:35 +0000
Message-ID: <249428.c1684732636@nixpkgs.nixlore.dev>
In-Reply-To: <249428@nixpkgs.nixlore.dev>
References: <249428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249428#issuecomment-1684732636
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Are all terminals in nixos are wrapped as .*-wrapped? Why?


`wrapProgram` which moves the binary for the terminal to `.*-wrapped` and replaces it with a shell script which exports env vars and launches the program with extra flags
