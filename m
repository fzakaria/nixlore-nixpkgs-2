From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Large binaries in the dev output of the linux kernel
Date: Sun, 09 Jul 2023 09:48:33 +0000
Message-ID: <240765.c1627663568@nixpkgs.nixlore.dev>
In-Reply-To: <240765@nixpkgs.nixlore.dev>
References: <240765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240765#issuecomment-1627663568
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i quickly checked and this was introduced in https://github.com/NixOS/nixpkgs/commit/d57568fcad7e3a9364850cb1c25d7a34693c02d5, for being able to use GDB. So this could be moved to a debug output, but currently there doesn't seem to be one.
