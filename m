From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 06 Aug 2023 04:34:25 +0000
Message-ID: <194908.c1666711209@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#issuecomment-1666711209
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `shellcheck` on the Bash script in `update.nix` and fixed all the issues, and I separated `default.nix` into `darwin.nix` and `linux.nix`
