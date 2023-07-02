From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 20:26:58 +0000
Message-ID: <241119.c1616809012@nixpkgs.nixlore.dev>
In-Reply-To: <241119@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#issuecomment-1616809012
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada It makes sense, I added a `babashka-unwrapped`  derivation.

It's not clear in the git diff, but the `babahka-unwrapped.nix` is the previous `babashka.nix` file, I only changed the pname.

I also noticed that we can remove the `jdk` dependency in the `neil` package.
