From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toGitINI hangs on derivations
Date: Sat, 11 Sep 2021 22:12:05 +0000
Message-ID: <137390.c917492974@nixpkgs.nixlore.dev>
In-Reply-To: <137390@nixpkgs.nixlore.dev>
References: <137390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137390#issuecomment-917492974
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it shouldn't be possible to use derivation as a attrset for this function, but store paths could be useful which is similar to `builtins.toJSON`'s behavior
