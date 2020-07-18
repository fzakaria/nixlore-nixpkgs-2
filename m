From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.44.1 -> 1.45.0
Date: Sat, 18 Jul 2020 03:18:47 +0000
Message-ID: <93364.c660415759@nixpkgs.nixlore.dev>
In-Reply-To: <93364@nixpkgs.nixlore.dev>
References: <93364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93364#issuecomment-660415759
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fd`, `gitAndTools.delta`, `miniserve` and `ripgrep` build successfully on darwin.

For future updates would it be possible to split them by adding the new version first and change the default in another PR so we can test packages without having to build `rust` from source?
