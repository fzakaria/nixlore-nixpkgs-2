From: "nicks" <nicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tilt: missing embedded assets
Date: Wed, 11 Oct 2023 22:57:28 +0000
Message-ID: <260411.c1758658368@nixpkgs.nixlore.dev>
In-Reply-To: <260411@nixpkgs.nixlore.dev>
References: <260411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260411#issuecomment-1758658368
X-GitHub-Login: nicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the breakage.

Ya, it needs to build the js assets. There's a good example in the homebrew formula:
https://github.com/Homebrew/homebrew-core/blob/faea31354e37ab5d21a9ce4ebea6bee209f3d9c3/Formula/t/tilt.rb

This will make everything more hermetic and faster overall so it's a good change anyway.
