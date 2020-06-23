From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 19:53:14 +0000
Message-ID: <91347.c648383549@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648383549
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, on mac I want to use the system clang, which is what it normally does. Under nix-shell it will do the same as before, as it will use the CC environment variable.
