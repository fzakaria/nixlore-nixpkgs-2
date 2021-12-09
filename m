From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 14:18:29 +0000
Message-ID: <124556.c989894466@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-989894466
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things that we should add:

- `set -euo pipefail` in the script
- `-Werror -Wall -Wpedantic` is a must
- let the user choose/override the compiler
- let the user choose to enable/disable `-fsanitize=address -fsanitize=undefined`

**note**: this is done now.
