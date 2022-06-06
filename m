From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages: update to Quicklisp 2022-02-20
Date: Mon, 06 Jun 2022 12:44:24 +0000
Message-ID: <176413.c1147406760@nixpkgs.nixlore.dev>
In-Reply-To: <176413@nixpkgs.nixlore.dev>
References: <176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176413#issuecomment-1147406760
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, apparently there is a circular dep in Quicklisp (between .asd files not between systems within, but unfortunately precompilation is a hell if we do not follow .asd files as units; we can just drop something if it is simply tests, though)

The trace lists a lot of packages; which of them build?
