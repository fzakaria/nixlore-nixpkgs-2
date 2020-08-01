From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgres Add syslog option
Date: Sat, 01 Aug 2020 13:44:15 +0000
Message-ID: <94231.c667534538@nixpkgs.nixlore.dev>
In-Reply-To: <94231@nixpkgs.nixlore.dev>
References: <94231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94231#issuecomment-667534538
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think that writing of files into `/var/lib/postgresql/PG_VERSION/log` is because of the logging collector. I'm not sure what happens to stderr.
