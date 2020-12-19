From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sat, 19 Dec 2020 23:48:28 +0000
Message-ID: <89775.c748540835@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-748540835
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they ship LLDB in the newer NDKs so had to conditionally add a new search path to autoPatchelf.

- Default emulator updated to 30.3.4
- Default NDK updated to 22.0.7026061
- Fix attribute not found issue when fetching system images that don't exist for certain combinations of API/image type/image ABI
