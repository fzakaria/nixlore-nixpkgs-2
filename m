From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sat, 27 May 2023 21:49:08 +0000
Message-ID: <234498.c1565699047@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#issuecomment-1565699047
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a failure on startup about a missing database file.
I'm guessing that the original setup for this included creating the users.db file.
I'm going to look at adding a step to do that automatically for the user.
(putting this in draft until then).
