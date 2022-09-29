From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 12:04:11 +0000
Message-ID: <193493.c1262181289@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1262181289
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `buildPhase` (and `patchPhase` for that matter) should patch shebangs even if it not necessary for the build instructions? Isn’t that part of the default `fixupPhase` and controlled with `dontPatchShebangs`?
