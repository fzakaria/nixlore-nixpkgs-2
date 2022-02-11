From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `spice-gtk` fails because it cannot find Python's `pyparsing`
Date: Fri, 11 Feb 2022 20:39:24 +0000
Message-ID: <159270.c1036602810@nixpkgs.nixlore.dev>
In-Reply-To: <159270@nixpkgs.nixlore.dev>
References: <159270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159270#issuecomment-1036602810
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...and now I see that this is fixed by #156305 . I did my search before, but I haven't seen that one.

#156305 fixed `spice`, not `spice-gtk`.

`spice-gtk`, like `spice`, pulls in `spice-common` as a Git submodule.
