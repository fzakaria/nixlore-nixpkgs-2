From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 21:05:00 +0000
Message-ID: <101796.c717538691@nixpkgs.nixlore.dev>
In-Reply-To: <101796@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#issuecomment-717538691
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either I'm blind or this is a bug with nix.

No magic, you have `darwin` parameter on line 12.
To fix problem, use `inherit (darwin) libobjc` in all-packages.nix.
