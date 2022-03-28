From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Mon, 28 Mar 2022 22:45:00 +0000
Message-ID: <165321.c1081225391@nixpkgs.nixlore.dev>
In-Reply-To: <165321@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#issuecomment-1081225391
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this derivation overrides the `installPhase`, `postInstall` wasn't being run automatically. Just pushed a change that fixes that.

I now think this PR is ready to be merged.
