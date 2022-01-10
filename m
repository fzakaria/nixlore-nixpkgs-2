From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.34.2 -> 0.34.3
Date: Mon, 10 Jan 2022 17:34:05 +0000
Message-ID: <154309.c1009162693@nixpkgs.nixlore.dev>
In-Reply-To: <154309@nixpkgs.nixlore.dev>
References: <154309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154309#issuecomment-1009162693
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an upstream issue about this? Not a fan of simply disabling tests that quickly.

It seems the list of it is here:

https://nmbug.notmuchmail.org/status/

There are many tests that all of a suddenly fail, couldn't find a common denominator for all of them... I also don't have time right now to bisect this. The issue is that this failure blocks many mail clients that depend on notmuch.
