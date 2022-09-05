From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Mon, 05 Sep 2022 11:54:54 +0000
Message-ID: <177952.c1236903054@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1236903054
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that should be fixed right in `stdenv` with one of the solutions above. As far as I can tell, all the other occurrences of `$out` are properly quoted, so let's fix that one too.

Fwiw, it is technically necessary to quote store paths because the store directory itself could be set to something with spaces in it
