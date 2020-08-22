From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 21:59:56 +0000
Message-ID: <96005.c678700014@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-678700014
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this will need a changelog entry because it is a breaking change.

Just the changes to `makeInitrd`, or those to the `boot.initrd` module as well?
Strictly speaking the `compressor` option is marked as internal, so breaking it should not need documentation? On the other hand I can imagine people actually use this option, internal or not.
