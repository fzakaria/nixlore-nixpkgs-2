From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang_odbc not building correctly on OSX/darwin
Date: Sat, 17 Oct 2020 15:56:38 +0000
Message-ID: <94644.c711034450@nixpkgs.nixlore.dev>
In-Reply-To: <94644@nixpkgs.nixlore.dev>
References: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644#issuecomment-711034450
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would advise to try to build erlang locally, you can just try `nix-build -A erlang`. That should give you the logs from the configure step that is trying to figure out if odbc should be build. From there, you should be able to get a bit more ideas about what made that check fail.
