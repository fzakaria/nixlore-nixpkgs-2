From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp fails to build
Date: Tue, 10 Jan 2023 21:59:48 +0000
Message-ID: <206958.c1377947636@nixpkgs.nixlore.dev>
In-Reply-To: <206958@nixpkgs.nixlore.dev>
References: <206958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206958#issuecomment-1377947636
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran into this issue and used the work around from x418, but after I got an error due to it not finding `readline6` when updating today I tried removing the workaround, and this issue seems to now be fixed as far as I can tell.

I tried rebuilding my flake again today and can confirm that it builds without the clisp overlay for me (I am on the unstable channel).
